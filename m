From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_renoise:_3.3.2_=E2=86=92_3.4.3?=
Date: Sun, 03 Dec 2023 04:05:14 +0000
Message-ID: <271772.rc1412978809@nixpkgs.nixlore.dev>
In-Reply-To: <271772.patch.c1f435acb5b9@nixpkgs.nixlore.dev>
References: <271772@nixpkgs.nixlore.dev> <271772.patch.c1f435acb5b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271772#discussion_r1412978809
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -12,21 +12,31 @@ in
> [...]
> +          "https://files.renoise.com/demo/Renoise_"
> +          (urlVersion version)
> +          "_Demo_Linux"
> +          archSuffix
> +          ".tar.gz"
> +        ];
> +    in fetchurl {
> +      urls = map mkUrl (lib.attrsets.cartesianProductOfSets {

this evals to this for me

`[ "https://files.renoise.com/demo/Renoise_3_4_3_Demo_Linux_x86_64.tar.gz" "https://web.archive.org/web/https://files.renoise.com/demo/Renoise_3_4_3_Demo_Linux_x86_64.tar.gz" "https://files.renoise.com/demo/Renoise_3_4_3_Demo_Linux.tar.gz" "https://web.archive.org/web/https://files.renoise.com/demo/Renoise_3_4_3_Demo_Linux.tar.gz" ]`

only first url actually works
