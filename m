From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peakperf: init at 1.17-unstable-2024-10-07
Date: Sun, 29 Dec 2024 08:32:53 +0000
Message-ID: <366989.rc1899086523@nixpkgs.nixlore.dev>
In-Reply-To: <366989.patch.33b717475894@nixpkgs.nixlore.dev>
References: <366989@nixpkgs.nixlore.dev> <366989.patch.33b717475894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366989#discussion_r1899086523
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peakperf/package.nix b/pkgs/by-name/pe/peakperf/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    cudaPackages.cuda_nvml_dev
> +  ];
> +
> +  postInstall = ''
> +    installManPage ${finalAttrs.src}/peakperf.1
> +  '';
> +
> +  meta = {

```suggestion
  '';
  
  passthru = {
    updateScript = unstableGitUpdater { };
  };

  meta = {
```
