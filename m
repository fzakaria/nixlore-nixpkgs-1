From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 24 Nov 2024 02:58:26 +0000
Message-ID: <354543.rc1855337487@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1855279363@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1855279363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1855337487
X-GitHub-Login: rc-zb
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

Because `folderName` is essentially the original name concatenated, not the font (family) name of the released patched font, some of which have to deviate from the former due to their RFN policy. Also, the texts in the preview images on the website are [generated](https://github.com/ryanoasis/nerd-fonts/blob/master/bin/scripts/generate-font-image-previews.sh) from `patchedName` instead of `folderName`.
