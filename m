From: "este-rs" <este-rs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_renoise:_3.3.2_=E2=86=92_3.4.3?=
Date: Sun, 03 Dec 2023 08:16:36 +0000
Message-ID: <271772.rc1413023808@nixpkgs.nixlore.dev>
In-Reply-To: <271772.rc1412978809@nixpkgs.nixlore.dev>
References: <271772@nixpkgs.nixlore.dev> <271772.rc1412978809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271772#discussion_r1413023808
X-GitHub-Login: este-rs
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

So the idea here is to allow a user to override `version` and `src.hash` and still get a coherent derivation. An archive.org link is also important because it’s going to keep the derivation fresh even if renoise.com decides to move on to a new version. If we don’t care about this form of backwards compat, we can rip all of it out in favor of the live URL (the first one in the list).
