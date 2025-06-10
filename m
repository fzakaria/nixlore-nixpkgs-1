From: "SamueleFacenda" <SamueleFacenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains-plugin (github-copilot)
Date: Tue, 10 Jun 2025 12:36:18 +0000
Message-ID: <400317.c2959035078@nixpkgs.nixlore.dev>
In-Reply-To: <400317@nixpkgs.nixlore.dev>
References: <400317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400317#issuecomment-2959035078
X-GitHub-Login: SamueleFacenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello I have a (dirty but stable) fix!
Now (for `linux-x64` but not for `linux-arm64`) instead of the offsets there are these placeholders, I tried computing the right values and replacing them but it didn't work. I found out that in the binary there are hardcoded offsets of payload and prelude (and also their sizes, but it doesn't matter) as decimal strings. So I use grep to find the start of the two sections, using the initial prelude string as they do in `pkg` too and the gzip magic bytes for the payload. I do it before and after patching and I replace the old values with the newer ones.
This fix is dirty but also the previous fix was kinda dirty.
Here there is the script.
```
agent='copilot-agent/native/${super.lib.toLower super.stdenv.hostPlatform.uname.system}${
  {
    x86_64 = "-x64";
    aarch64 = "-arm64";
  }
  .${super.stdenv.hostPlatform.uname.processor} or ""
}/copilot-language-server'

# Helper: find the offset of the payload by matching gzip magic bytes
find_payload_offset() {
  grep -aobUam1 -f <(printf '\x1f\x8b\x08\x00') "$agent" | cut -d: -f1
}

# Helper: find the offset of the prelude by searching for function string start
find_prelude_offset() {
  local prelude_string='(function(process, require, console, EXECPATH_FD, PAYLOAD_POSITION, PAYLOAD_SIZE) {'
  grep -obUa -- "$prelude_string" "$agent" | cut -d: -f1
}

before_payload_position="$(find_payload_offset)"
before_prelude_position="$(find_prelude_offset)"

patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $agent
patchelf --set-rpath ${
  super.lib.makeLibraryPath [
    super.glibc
    super.gcc-unwrapped
  ]
} $agent
chmod +x $agent
        
after_payload_position="$(find_payload_offset)"
after_prelude_position="$(find_prelude_offset)"

# There are hardcoded positions in the binary, then it replaces the placeholders by himself
sed -i -e "s/$before_payload_position/$after_payload_position/g" "$agent"        
sed -i -e "s/$before_prelude_position/$after_prelude_position/g" "$agent"
```
I you want [I have an overlay](https://github.com/SamueleFacenda/nixos-config/blob/c3df35b40b7e501398ebf7cb53ed0115d65733d9/overlays/jetbrains-plugins.nix) that let's you use `jetbrains.plugins.github-copilot-fixed` (as derivation) as a plugin.
