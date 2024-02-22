From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-together: init at 0.1.0-alpha.26
Date: Thu, 22 Feb 2024 18:54:17 +0000
Message-ID: <280382.rc1499748970@nixpkgs.nixlore.dev>
In-Reply-To: <280382.patch.7b7cebb5650e@nixpkgs.nixlore.dev>
References: <280382@nixpkgs.nixlore.dev> <280382.patch.7b7cebb5650e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280382#discussion_r1499748970
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-together/package.nix b/pkgs/by-name/gi/git-together/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "kejadlen";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-2HgOaqlX0mmmvRlALHm90NAdIhby/jWUJO63bQFqc+4=";
> +  };
> +
> +  nativeBuildInputs = [pkg-config];
> +  buildInputs = [openssl] ++ lib.optional stdenv.isDarwin darwin.Security;

```suggestion
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin darwin.Security;
```
