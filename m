From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Thu, 21 Nov 2024 15:57:10 +0000
Message-ID: <354543.rc1852407372@nixpkgs.nixlore.dev>
In-Reply-To: <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1852407372
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +        else
> +          "0-unstable-" + builtins.head (lib.strings.splitString "T" releaseInfo.published_at);
> +
> +      src =
> +        let
> +          filename = folderName + ".tar.xz";
> +          url = (firstFound (a: a.name == filename) releaseInfo.assets).browser_download_url;
> +          hash = (firstFound (i: i.filename == filename) hashes).hash;

It should be trivial tor construct the URL of the `.tar.xz` asset from the keys in the hashes json file, and the `releaseInfo` is not needed IMO.
