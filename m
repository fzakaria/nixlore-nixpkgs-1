From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm2world: init at unstable-2024-02-25
Date: Sat, 04 Jan 2025 17:12:57 +0000
Message-ID: <302303.rc1903127614@nixpkgs.nixlore.dev>
In-Reply-To: <302303.patch.ebe36620c624@nixpkgs.nixlore.dev>
References: <302303@nixpkgs.nixlore.dev> <302303.patch.ebe36620c624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302303#discussion_r1903127614
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osm2world/package.nix b/pkgs/by-name/os/osm2world/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    maintainers = with maintainers; [ eliandoran ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" ];
> +    sourceProvenance = with sourceTypes; [
> +      fromSource
> +      binaryBytecode  # dependencies
> +    ];
> +    mainProgram = "osm2world";
> +  };

```suggestion
  meta = {
    description = "OSM2World is a converter that creates three-dimensional models of the world from OpenStreetMap data";
    homepage = "https://osm2world.org";
    changelog = "https://github.com/tordanik/OSM2World/blob/${src.rev}/doc/changes.txt";
    license = lib.licenses.lgpl3Plus;
    maintainers = with lib.maintainers; [ eliandoran ];
    platforms = [ "x86_64-linux" "x86_64-darwin" ];
    sourceProvenance = with lib.sourceTypes; [
      fromSource
      binaryBytecode  # dependencies
    ];
    mainProgram = "osm2world";
  };
```

(needs `rec`)
