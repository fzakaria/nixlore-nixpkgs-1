From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows11-fonts: init at 10.0.26100.1742-3, windows10-fonts: init at 10.0.19045.2006-1
Date: Sun, 15 Nov 2026 12:53:57 +0000
Message-ID: <315274.c6894617729@nixpkgs.nixlore.dev>
In-Reply-To: <315274@nixpkgs.nixlore.dev>
References: <315274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315274#issuecomment-6894617729
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a way to avoid downloading the whole 5.4 GB ISO here. Microsoft's server supports range requests, and the fonts sit in a small part of `install.wim`, so a fixed-output derivation can fetch just those parts into a sparse file and run the same `7z` extraction on it.

For the 26100.1742 ISO in this PR that's 17 range requests and about 207 MiB instead of 5.4 GB. It builds in the sandbox in under 30 seconds, and the 142 fonts come out byte-identical to what wimlib extracts (wimlib checks every file against the hashes stored in the WIM). A rebuild gives the same hash. Tested on x86_64-linux.

The range list comes from tracing which bytes `7z` reads, once per ISO, so it only changes when the ISO does. If it's ever wrong, the build fails instead of producing broken fonts. I wrote the tracer as an update script: given an ISO URL it rewrites the range list, the version and the hash, in about 20 seconds.

The fetch looks roughly like this, `ranges.nix` being the WIM's offset and size in the ISO plus the list of `[ start end ]` pairs:

```nix
src = stdenvNoCC.mkDerivation {
  name = "windows11-fonts-${version}-extracted";
  nativeBuildInputs = [ curl p7zip ];
  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
  buildCommand = ''
    truncate -s ${toString wimSize} install.wim
    ${lib.concatMapStrings (r: ''
      curl --fail --retry 5 --range ${toString (wimOffset + lib.elemAt r 0)}-${toString (wimOffset + lib.elemAt r 1)} ${url} \
        | dd of=install.wim bs=4M seek=${toString (lib.elemAt r 0)} oflag=seek_bytes conv=notrunc iflag=fullblock
    '') ranges}
    mkdir -p $out && cd $out
    7z x "$OLDPWD/install.wim" -r- 'Windows/Fonts/*.ttf' 'Windows/Fonts/*.ttc' \
      'Windows/System32/Licenses/neutral/*/*/license.rtf'
  '';
  outputHashMode = "recursive";
  outputHash = "sha256-ViZTSntLTw4lgLyd15jGzzOUoyPWhTL33bYzLkEtP+8=";
};
```

Your per-language outputs work unchanged on top of it, only the unpack step goes away.

If you're still working on this, I'm happy to send it as a commit for your branch, with the range list and the update script. If you don't have time for it anymore, I could open a new PR that builds on yours, with you as co-author.
