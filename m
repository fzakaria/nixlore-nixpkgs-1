From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbgate: init at 5.2.8
Date: Sun, 02 Jun 2024 14:47:17 +0000
Message-ID: <311405.rc1623464874@nixpkgs.nixlore.dev>
In-Reply-To: <311405.patch.481f0b1409e5@nixpkgs.nixlore.dev>
References: <311405@nixpkgs.nixlore.dev> <311405.patch.481f0b1409e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311405#discussion_r1623464874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbgate/package.nix b/pkgs/by-name/db/dbgate/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +          hash = "sha256-/Vfd0R+Mzx1CJKkC7dj99pbuuyh8PJtbYlH3wtwVxSM=";
> +        };
> +        x86_64-darwin = {
> +          url = "https://github.com/${pname}/${pname}/releases/download/v${version}/${pname}-${version}-mac_x64.dmg";
> +          hash = "sha256-1kC5CNgD3KGR3nd14cBHhYKCThualLKR3CE4KGKh/Hs=";
> +        };
> +      }
> +      .${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");

```suggestion
      .${stdenv.system} or (throw "dbgate: ${stdenv.system} is unsupported.");
```
