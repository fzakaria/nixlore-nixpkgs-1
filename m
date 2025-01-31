From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Fri, 31 Jan 2025 17:21:25 +0000
Message-ID: <370869.rc1937639525@nixpkgs.nixlore.dev>
In-Reply-To: <370869.patch.87521c59b636@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev> <370869.patch.87521c59b636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#discussion_r1937639525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/add-bin-to-path.sh b/pkgs/build-support/setup-hooks/add-bin-to-path.sh
> @@ -0,0 +1,15 @@
> +# shellcheck shell=bash
> +# This setup hook add $out/bin to the PATH environment variable.
> +
> +export PATH
> +
> +addBinToPath () {
> +    # shellcheck disable=SC2154
> +    if [ -d "$out/bin" ]; then

Shouldn't we log something if the directory doesn't exist?
