From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: init at 1.7.34
Date: Mon, 13 May 2024 17:07:17 +0000
Message-ID: <309886.rc1598790802@nixpkgs.nixlore.dev>
In-Reply-To: <309886.rc1598112485@nixpkgs.nixlore.dev>
References: <309886@nixpkgs.nixlore.dev> <309886.rc1598112485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309886#discussion_r1598790802
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    .${targetPlatform.system} or (throw "${targetPlatform.system} is unsupported.");
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "bombsquad";
> +  version = "1.7.34";
> +  sourceRoot = ".";
> +  src = fetchurl {
> +    url = "https://files.ballistica.net/bombsquad/builds/${archive.name}_${finalAttrs.version}.tar.gz";

I would suggest using `writeShellApplication` instead of `writeShellScript` as the Nixpkgs manual says this about `writeShellApplication`:

> It automatically sets the PATH of the script to contain all of the listed inputs, sets some sanity shellopts (errexit, nounset, pipefail), and checks the resulting script with [shellcheck](https://github.com/koalaman/shellcheck).

https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeShellApplication

```nix
passthru.updateScript = lib.getExe (writeShellApplication {
  name = "filebot-versionLister";
  runtimeInputs = [
    curl
    sed
  ];
  text = ''
    curl -s https://www.filebot.net \ 
          | sed -rne 's,^.*FileBot_([0-9]*\.[0-9]+\.[0-9]+)-portable.tar.xz.*,\1,p' 
  '';
});
```
