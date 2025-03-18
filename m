From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kubernetes-validate: init at 1.31.0
Date: Tue, 18 Mar 2025 12:41:50 +0000
Message-ID: <356174.rc2000960115@nixpkgs.nixlore.dev>
In-Reply-To: <356174.patch.720170e06206@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev> <356174.patch.720170e06206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174#discussion_r2000960115
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubernetes-validate/package.nix b/pkgs/by-name/ku/kubernetes-validate/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +      ;
> +  }
> +  ''
> +    mkdir -p $out/bin
> +    for bin in ${lib.getBin kubernetes-validate}/bin/*; do
> +      ln -s ${pythonEnv}/bin/$(basename "$bin") $out/bin/
> +    done
> +  ''

Why not using `buildPythonApplicaton`?
