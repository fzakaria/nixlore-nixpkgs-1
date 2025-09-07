From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fitparse: init at 1.2.0; garmin-grafana: init at 0.3.0
Date: Sun, 07 Sep 2025 14:17:45 +0000
Message-ID: <403107.rc2328703911@nixpkgs.nixlore.dev>
In-Reply-To: <403107.patch.f179b6d645a0@nixpkgs.nixlore.dev>
References: <403107@nixpkgs.nixlore.dev> <403107.patch.f179b6d645a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403107#discussion_r2328703911
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garmin-grafana/package.nix b/pkgs/by-name/ga/garmin-grafana/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    python-dotenv
> +  ];
> +
> +  doCheck = false; # there are no tests
> +
> +  dontCheckRuntimeDeps = true;
> +
> +  passthru.grafana-dashboard = "${src}/Grafana_Dashboard/Garmin-Grafana-Dashboard.json"; # can be provisioned to Grafana

Do we need to pull in the whole src closure here? The JSON file could be copied into the package's `$out` as a `postInstall` step.
