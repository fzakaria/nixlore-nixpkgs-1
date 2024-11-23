From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 23 Nov 2024 22:21:52 +0000
Message-ID: <354543.rc1855279363@nixpkgs.nixlore.dev>
In-Reply-To: <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1855279363
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +          inherit url sha256;
> +        };
> +
> +      sourceRoot = ".";
> +
> +      installPhase =
> +        let
> +          dirName = lib.strings.concatStrings (lib.strings.splitString " " patchedName);

BTW Why did you decide to not use `folderName` here?
