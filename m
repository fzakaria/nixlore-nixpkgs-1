From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snakemake: 8.20.1 -> 8.23.0
Date: Tue, 15 Oct 2024 09:55:12 +0000
Message-ID: <348616.rc1800835049@nixpkgs.nixlore.dev>
In-Reply-To: <348616.rc1800744489@nixpkgs.nixlore.dev>
References: <348616@nixpkgs.nixlore.dev> <348616.rc1800744489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348616#discussion_r1800835049
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snakemake/package.nix b/pkgs/by-name/sn/snakemake/package.nix
> @@ -69,7 +73,9 @@ python3.pkgs.buildPythonApplication rec {
>      snakemake-executor-plugin-cluster-generic
>      snakemake-storage-plugin-fs
>      stress
> +    versionCheckHook

Usually, `versionCheckHook` is added to `nativeInstallCheckInputs` indeed.
However, when I do that with python packages, the hook never runs. I have found that in Python packages, people would put this hook in `nativeCheckInputs` instead, so I have done the same (and it works).
