From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.humann: init at 3.0.0
Date: Tue, 10 Sep 2024 12:42:34 +0000
Message-ID: <340539.rc1751877084@nixpkgs.nixlore.dev>
In-Reply-To: <340539.patch.a37e8bc5b435@nixpkgs.nixlore.dev>
References: <340539@nixpkgs.nixlore.dev> <340539.patch.a37e8bc5b435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340539#discussion_r1751877084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humann/default.nix b/pkgs/development/python-modules/humann/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    done
> +
> +    ${lib.optionalString (humann-db != null) ''
> +      rm -rf $out/${python.sitePackages}/humann/data
> +      substituteInPlace $out/${python.sitePackages}/humann/humann.cfg \
> +        --replace "data/chocophlan_DEMO" "${humann-db}/nucleotide_database" \
> +        --replace "data/uniref_DEMO" "${humann-db}/protein_database" \
> +        --replace "data/misc" "${humann-db}/utility_mapping"

We should use --replace-fail here
