From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: init at 1.7.34
Date: Mon, 13 May 2024 13:54:42 +0000
Message-ID: <309886.rc1598520585@nixpkgs.nixlore.dev>
In-Reply-To: <309886.rc1598112485@nixpkgs.nixlore.dev>
References: <309886@nixpkgs.nixlore.dev> <309886.rc1598112485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309886#discussion_r1598520585
X-GitHub-Login: Mrmaxmeier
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

Hi! 
> Btw, could you provide insights on how often you have to update the pkg version in your AUR build?

I've updated the AUR package a bunch, though I've also missed a lot of releases.. :)
https://aur.archlinux.org/cgit/aur.git/log/?h=bombsquad

As far as I know, Nixpkgs has cool automatic infrastructure to create update PRs.
Something like this might work:
```nix
  passthru.updateScript = genericUpdater {
    versionLister = writeShellScript "bombsquad-versionLister" ''
      curl -sL "https://files.ballistica.net/bombsquad/builds/CHANGELOG.md" \
        | grep -oP '^### \K\d+\.\d+\.\d+' \
        | head -n 1
    '';
  };
```
(^ adapted from https://github.com/NixOS/nixpkgs/blob/068c0e3c956eb0738beb212b6331a59c4fec7df5/pkgs/applications/video/filebot/default.nix#L47-L52)
