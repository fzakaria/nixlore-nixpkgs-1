From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-slurm-exporter: init at 0.20
Date: Mon, 23 Jun 2025 16:47:43 +0000
Message-ID: <417482.rc2162050015@nixpkgs.nixlore.dev>
In-Reply-To: <417482.rc2161194749@nixpkgs.nixlore.dev>
References: <417482@nixpkgs.nixlore.dev> <417482.rc2161194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417482#discussion_r2162050015
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix b/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "prometheus-slurm-exporter";
> +    rev = finalAttrs.version;
> +    hash = "sha256-KS9LoDuLQFq3KoKpHd8vg1jw20YCNRJNJrnBnu5vxvs=";
> +  };
> +
> +  vendorHash = "sha256-A1dd9T9SIEHDCiVT2UwV6T02BSLh9ej6LC/2l54hgwI=";
> +
> +  # Fails to find sinfo during test

Even with a custom `$SLURM_CONF` passed, I don't seem to be able to find a way around actually having a running `slurmd` instance in the test environment. And my nixpkgs-fu is not yet at the point where I can say (a) if that's acceptable for a test at the package level, or (b) how I would accomplish that.
