From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmodman: init at 0.2.3
Date: Mon, 02 Dec 2024 06:22:15 +0000
Message-ID: <266887.rc1865286751@nixpkgs.nixlore.dev>
In-Reply-To: <266887.patch.dafdde4ccdf7@nixpkgs.nixlore.dev>
References: <266887@nixpkgs.nixlore.dev> <266887.patch.dafdde4ccdf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266887#discussion_r1865286751
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmodman/package.nix b/pkgs/by-name/dm/dmodman/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  postInstall = lib.optionalString nxmUrlHandler ''
> +    mkdir -p $out/share/applications
> +    substitute dmodman.desktop $out/share/applications/dmodman.desktop \
> +      --replace 'Exec=dmodman' "Exec=$out/bin/dmodman"

```suggestion
```
#308324
