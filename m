From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: disable automatic updates
Date: Sat, 24 Feb 2024 09:12:58 +0000
Message-ID: <289214.rc1501375478@nixpkgs.nixlore.dev>
In-Reply-To: <289214.rc1501225752@nixpkgs.nixlore.dev>
References: <289214@nixpkgs.nixlore.dev> <289214.rc1501225752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289214#discussion_r1501375478
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -87,8 +87,11 @@ let
> [...]
>  
> -    # The feature disable is needed for VAAPI to work correctly: https://github.com/brave/brave-browser/issues/20935
> -  disableFeatures = optional enableVideoAcceleration "UseChromeOSDirectVideoDecoder";
> +  disableFeatures = [
> +    "OutdatedBuildDetector" # disable automatic updates
> +  ]
> +  # The feature disable is needed for VAAPI to work correctly: https://github.com/brave/brave-browser/issues/20935
> +  ++ optional enableVideoAcceleration "UseChromeOSDirectVideoDecoder";

While I understand your perspective, I find myself unable to fully endorse it. For beginners, the use of `lib.optional` often leads to confusion, particularly with the incorrect syntax (ex: `lib.optional predicate [ item1 item2 ]`), resulting in items being doubly wrapped within two nested lists. This frequent misunderstanding adds to the complexity and is a common point of contention in reviews.

Moreover, given that the attribute you're updating is in its plural form, it seems logical to me to employ `lib.optionals` in this context.

Additionally, there is also some relevant discussion on this topic on Discourse: [https://discourse.nixos.org/t/lib-optional-considered-harmful/7081](https://discourse.nixos.org/t/lib-optional-considered-harmful/7081).

I advocate for the use of `lib.optionals` when appropriate, even though `lib.optional` might technically suffice. This stance is based on striving for clarity and reducing common errors, especially for those new to Nix.
