From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-slurm-exporter: init at 0.20
Date: Mon, 23 Jun 2025 14:49:04 +0000
Message-ID: <417482.rc2161819119@nixpkgs.nixlore.dev>
In-Reply-To: <417482.rc2161194749@nixpkgs.nixlore.dev>
References: <417482@nixpkgs.nixlore.dev> <417482.rc2161194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417482#discussion_r2161819119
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

Yeah, the problem isn't actually the slurm executables per se, but rather that the tests appear to expect a working slurm environment. With `nativeCheckInputs = [ slurm ];` it still fails on the first slurm command invocation: `sinfo -h -o %C`:
```
sinfo: error: resolve_ctls_from_dns_srv: res_nsearch error: Unknown host
sinfo: error: fetch_config: DNS SRV lookup failed
sinfo: error: _establish_config_source: failed to fetch config
sinfo: fatal: Could not establish a configuration source
```

AFAICS, the tests make no attempt to set up a `SLURM_CONF`. Still looking into a way to get the tests running, somehow.
