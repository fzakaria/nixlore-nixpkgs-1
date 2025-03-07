From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 0.12.5 -> 0.12.8
Date: Fri, 07 Mar 2025 02:51:48 +0000
Message-ID: <386321.rc1984370225@nixpkgs.nixlore.dev>
In-Reply-To: <386321.rc1983825689@nixpkgs.nixlore.dev>
References: <386321@nixpkgs.nixlore.dev> <386321.rc1983825689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386321#discussion_r1984370225
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
> @@ -8,12 +8,20 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/com-lihaoyi/mill/releases/download/${finalAttrs.version}/${finalAttrs.version}-assembly";
> -    hash = "sha256-DHslQS/uzwbZVdATQY3pqQgM51W+26x2AckQnDPVoFc=";
> -  };
> +  src =
> +    let
> +      millUrl =
> +        if lib.versionOlder finalAttrs.version "0.12.5" then

I agree, the mill package shouldn't need to handle different download locations based on version that adds unnecessary complexity.

I'll create a PR to try to fix vyxal's mill override to use the old source link for version 0.11.12
