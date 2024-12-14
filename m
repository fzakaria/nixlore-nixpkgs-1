From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: String escape fixes
Date: Sat, 14 Dec 2024 18:38:34 +0000
Message-ID: <365186.rc1885351898@nixpkgs.nixlore.dev>
In-Reply-To: <365186.rc1885329161@nixpkgs.nixlore.dev>
References: <365186@nixpkgs.nixlore.dev> <365186.rc1885329161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365186#discussion_r1885351898
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/hocon/test/comprehensive/default.nix b/pkgs/pkgs-lib/formats/hocon/test/comprehensive/default.nix
> @@ -37,7 +37,7 @@ let
>          "b"
>        ]
>      ];
> -    nasty_string = "\"@\n\\\t^*\b\f\n\0\";'''$";
> +    nasty_string = "\"@\n\\\t^*bf\n0\";'''$";

This is especially hilarious because if you look at the expected output, it "correctly" contains b, f and 0. Which means that nobody bothered actually checking it?

I think it would be more interesting if that string actually contained the characters it intended to contain (except the NUL byte, because that horribly breaks Nix …), but I couldn't figure out how to easily put a line feed into a string without actually putting verbatim into the file, so …
