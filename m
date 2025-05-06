From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphhopper: init at 10.2
Date: Tue, 06 May 2025 07:30:54 +0000
Message-ID: <394116.rc2074884641@nixpkgs.nixlore.dev>
In-Reply-To: <394116.patch.d79dde0c98d7@nixpkgs.nixlore.dev>
References: <394116@nixpkgs.nixlore.dev> <394116.patch.d79dde0c98d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394116#discussion_r2074884641
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphhopper/package.nix b/pkgs/by-name/gr/graphhopper/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +    description = "Fast and memory-efficient routing engine for OpenStreetMap";
> +    homepage = "https://www.graphhopper.com/";
> +    changelog = "https://github.com/graphhopper/graphhopper/releases/tag/${version.patch}";
> +    license = lib.licenses.asl20;
> +    maintainers = [
> +      lib.maintainers.baileylu
> +      lib.teams.geospatial
> +    ];

nixpkgs migrated to separate `meta.teams` attribute in a meanwhile.

```suggestion
    maintainers = with lib.maintainers; [ baileylu ];
    teams = [ lib.teams.geospatial ];
```
