From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-cli: 2.0.6 -> 2.2.4
Date: Thu, 20 Jun 2024 00:04:10 +0000
Message-ID: <319148.rc1646769016@nixpkgs.nixlore.dev>
In-Reply-To: <319148.rc1646615401@nixpkgs.nixlore.dev>
References: <319148@nixpkgs.nixlore.dev> <319148.rc1646615401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319148#discussion_r1646769016
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/immich-cli/default.nix b/pkgs/tools/misc/immich-cli/default.nix
> @@ -1,31 +1,53 @@
> [...]
> +    '';
> +
> +    passthru = {
> +      inherit open-api-typescript-sdk;
> +      tests.version = testers.testVersion { package = immich-cli; };
> +    };
> +
> +    meta = meta // { mainProgram = "immich"; };

Thanks for the review!
Fixed.
