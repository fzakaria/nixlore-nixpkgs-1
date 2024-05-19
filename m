From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic-qt: build from Git source to avoid mutable tarball
Date: Sun, 19 May 2024 23:18:15 +0000
Message-ID: <312997.rc1606121531@nixpkgs.nixlore.dev>
In-Reply-To: <312997.patch.5678aa05216e@nixpkgs.nixlore.dev>
References: <312997@nixpkgs.nixlore.dev> <312997.patch.5678aa05216e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312997#discussion_r1606121531
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmic-qt/package.nix b/pkgs/by-name/gm/gmic-qt/package.nix
> @@ -107,24 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
>        gimp-plugin = gimpPlugins.gmic;
>        inherit cimg gmic;
>      };
> -
> -    updateScript = writeShellScript "gmic-qt-update-script" ''

We should still have an update script because as-is nix-update and nixpkgs-update/r-ryantm will have a hard time finding updates both due to the lack of GitHub upstream releases (rather than just tags) and the fact that the tags have weird version strings. Maybe something like this?

```nix
    updateScript = nix-update-script {
      extraArgs = [ "--version-regex" "^v\\.(.*)" ];
    };
```

Also please remove the now-unused arguments from the top of the file
