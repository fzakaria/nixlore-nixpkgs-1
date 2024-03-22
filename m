From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkus: init at 3.8.3
Date: Fri, 22 Mar 2024 21:45:20 +0000
Message-ID: <298149.rc1536253180@nixpkgs.nixlore.dev>
In-Reply-To: <298149.patch.ee29fc964db5@nixpkgs.nixlore.dev>
References: <298149@nixpkgs.nixlore.dev> <298149.patch.ee29fc964db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298149#discussion_r1536253180
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: rec {
> +  pname = "quarkus-cli";
> +  version = "3.8.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/quarkusio/quarkus/releases/download/3.8.3/quarkus-cli-3.8.3.tar.gz";

```suggestion
    url = "https://github.com/quarkusio/quarkus/releases/download/${finalAttrs.version}/quarkus-cli-${finalAttrs.version}.tar.gz";
```
