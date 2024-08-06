From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Tue, 06 Aug 2024 17:30:39 +0000
Message-ID: <279011.rc1705891136@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1697804071@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1697804071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1705891136
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      inherit (nixosTests) gancio;
> +    };
> +  };
> +
> +  meta = {
> +    description = "Shared agenda for local communities, running on nodejs";
> +    homepage = "https://gancio.org/";
> +    changelog = "https://framagit.org/les/gancio/-/raw/v${version}/CHANGELOG.md?ref_type=tags";

This is not as fragile due to this using `rec` instead of `finalAttrs`. That being said, it's probably more correct to use:

```suggestion
    changelog = "https://framagit.org/les/gancio/-/raw/master/CHANGELOG.md";
```
