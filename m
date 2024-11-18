From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Mon, 18 Nov 2024 14:10:43 +0000
Message-ID: <325824.rc1846656692@nixpkgs.nixlore.dev>
In-Reply-To: <325824.rc1836965099@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.rc1836965099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1846656692
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      owner = "ente-io";
> +      repo = "ente";
> +      sparseCheckout = [ "web" ];
> +      rev = "photos-v${finalAttrs.version}";
> +      fetchSubmodules = true;
> +      hash = "sha256-DqfUUXY79CndEqPT8TR4PasLtaSCtqZaV2kp10Vu4PQ=";
> +    }
> +    + "/web";

> I'm using `finalAttrs` instead of `rec` here, thinking this was the recommendation where. I'm not sure how to use `name` with that.

Simple: `finalAttrs.src.name`
