From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-slurm-exporter: init at 0.20
Date: Tue, 17 Jun 2025 10:04:24 +0000
Message-ID: <417482.rc2151869620@nixpkgs.nixlore.dev>
In-Reply-To: <417482.patch.1b621248486f@nixpkgs.nixlore.dev>
References: <417482@nixpkgs.nixlore.dev> <417482.patch.1b621248486f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417482#discussion_r2151869620
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix b/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "Prometheus exporter for performance metrics from Slurm";
> +    inherit (src.meta) homepage;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ jherland ];
> +  };

```suggestion
  meta = {
    description = "Prometheus exporter for performance metrics from Slurm";
    inherit (finalAttrs.src.meta) homepage;
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [ jherland ];
    mainProgram = "prometheus-slurm-exporter";
  };
```
