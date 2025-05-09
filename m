From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-driver: use upstream chromium build
Date: Fri, 09 May 2025 08:07:08 +0000
Message-ID: <383876.rc2081156164@nixpkgs.nixlore.dev>
In-Reply-To: <383876.rc2075529568@nixpkgs.nixlore.dev>
References: <383876@nixpkgs.nixlore.dev> <383876.rc2075529568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383876#discussion_r2081156164
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
> @@ -8,27 +8,102 @@
> [...]
> +    };
> +
> +    nativeBuildInputs = [
> +      autoPatchelfHook
> +      patchelf
> +      makeWrapper
> +    ];
> +    buildInputs = [

not really, since they are not the same :/
I think it's easier to handle them ourselves rather than keeping track of the missing ones
