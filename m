From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-slurm-exporter: init at 0.20
Date: Mon, 23 Jun 2025 09:51:07 +0000
Message-ID: <417482.rc2161193205@nixpkgs.nixlore.dev>
In-Reply-To: <417482.patch.1b621248486f@nixpkgs.nixlore.dev>
References: <417482@nixpkgs.nixlore.dev> <417482.patch.1b621248486f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417482#discussion_r2161193205
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix b/pkgs/by-name/pr/prometheus-slurm-exporter/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  doCheck = false;
> +
> +  subPackages = [ "." ];
> +
> +  meta = {
> +    description = "Prometheus exporter for performance metrics from Slurm";
> +    inherit (finalAttrs.src.meta) homepage;
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```

https://github.com/vpenso/prometheus-slurm-exporter/blob/895c7c6b8fec16dc45ea2f97e9e2c2202606c30c/packages/rpm/prometheus-slurm-exporter.spec#L11

`lib.licenses.gpl3` is deprecated
