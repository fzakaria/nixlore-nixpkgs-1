From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgsql-tools: init at 2.0.6
Date: Tue, 01 Jul 2025 07:07:43 +0000
Message-ID: <421399.rc2176603987@nixpkgs.nixlore.dev>
In-Reply-To: <421399.patch.6533b5488ea7@nixpkgs.nixlore.dev>
References: <421399@nixpkgs.nixlore.dev> <421399.patch.6533b5488ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421399#discussion_r2176603987
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgsql-tools/package.nix b/pkgs/by-name/pg/pgsql-tools/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    fetchurl {
> +      url = "https://github.com/microsoft/pgsql-tools/releases/download/v${version}/pgsqltoolsservice-${arch}.tar.gz";
> +
> +      # When updating to a new version, use the ./fetch_hashes.sh script to calculate the hash for each architecture
> +      sha256 = selectSystem {
> +        aarch64-linux = "1vai84yqk34rkbddczvfr3m1g8d7hhcdigm4rk6zff4zhq133k4r";
> +        x86_64-linux = "101504x7lc98kfmzfp7mna48qcsf5df77f5y28asgnwysb1jjvq1";
> +      };

```suggestion
      hash = selectSystem {
        aarch64-linux = "";
        x86_64-linux = "";
      };
```
For hashes the attr is `hash`, and it has a different format. Regenerate hashes from errors (building `pgsql-tools.src` is enough), that's the Nixpkgs way. And delete the script
