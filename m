From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Tue, 19 Mar 2024 20:21:23 +0000
Message-ID: <281576.rc1531051712@nixpkgs.nixlore.dev>
In-Reply-To: <281576.patch.63746cac08fe@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.patch.63746cac08fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1531051712
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-add-driver-runpath-hook.sh b/pkgs/development/cuda-modules/setup-hooks/auto-add-driver-runpath-hook.sh
> @@ -0,0 +1,8 @@
> +# shellcheck shell=bash
> +# Run addDriverRunpath on all dynamically linked ELF files
> +echo "Sourcing auto-add-driver-runpath-hook"
> +
> +if [ -z "${dontUseAutoAddDriverRunpath-}" ]; then

From the other PR: https://github.com/NixOS/nixpkgs/blob/51557178a630c54cdab47edc0c366e54a29395db/pkgs/by-name/au/autoAddDriverRunpathHook/auto-add-driver-runpath-hook.sh#L25-L28
