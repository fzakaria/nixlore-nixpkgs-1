From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkus: init at 3.8.3
Date: Sat, 23 Mar 2024 19:01:59 +0000
Message-ID: <298149.rc1536678051@nixpkgs.nixlore.dev>
In-Reply-To: <298149.patch.ee29fc964db5@nixpkgs.nixlore.dev>
References: <298149@nixpkgs.nixlore.dev> <298149.patch.ee29fc964db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298149#discussion_r1536678051
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/{lib,bin}
> +
> +    cp ./lib/quarkus-cli-${finalAttrs.version}-runner.jar $out/lib
> +    cp ${finalAttrs.launcher} $out/bin/quarkus
> +    substituteInPlace $out/bin/quarkus --replace-quiet @LIB@ $out/lib --replace @OUT@ $out

```suggestion
    substituteInPlace $out/bin/quarkus --subst-var out
```
