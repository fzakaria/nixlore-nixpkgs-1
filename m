From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic-qt: build from Git source to avoid mutable tarball
Date: Mon, 20 May 2024 09:12:05 +0000
Message-ID: <312997.rc1606485954@nixpkgs.nixlore.dev>
In-Reply-To: <312997.rc1606121531@nixpkgs.nixlore.dev>
References: <312997@nixpkgs.nixlore.dev> <312997.rc1606121531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312997#discussion_r1606485954
X-GitHub-Login: jopejoe1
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

Using gitUpdater would be nicer for this, as it is specifically designed for git tags, which this is using for versions.

```nix
    updateScript = gitUpdater { 
      rev-prefix = "v.";
    };
```
