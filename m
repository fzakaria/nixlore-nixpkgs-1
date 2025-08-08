From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Fri, 08 Aug 2025 06:41:57 +0000
Message-ID: <422076.rc2262074846@nixpkgs.nixlore.dev>
In-Reply-To: <422076.rc2188197251@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.rc2188197251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2262074846
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -365,67 +365,103 @@ let
> [...]
> +          RemainAfterExit = true;
> +
>            StateDirectory = "acme/${cert}";
>  
>            BindPaths = [
>              "/var/lib/acme/.minica:/tmp/ca"
> -            "/var/lib/acme/${cert}:/tmp/${keyName}"
> +            "/var/lib/acme/${cert}:/tmp/out"

You're right that I didn't optimize for that part. When working on this code I had a hard time understanding which pieces had to go where and why and in which order. So I opted for an approach that makes it a bit more clear of what goes where.
