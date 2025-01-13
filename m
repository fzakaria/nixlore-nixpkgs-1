From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Mon, 13 Jan 2025 15:27:36 +0000
Message-ID: <370869.rc1913377684@nixpkgs.nixlore.dev>
In-Reply-To: <370869.rc1913355349@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev> <370869.rc1913355349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#discussion_r1913377684
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh b/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh
> @@ -0,0 +1,14 @@
> +# shellcheck shell=bash
> +# This setup hook set the HOME environment variable to a temporary directory.
> +
> +export HOME
> +
> +writableTmpDirAsHome () {
> +    if [[ ! -w "$HOME" ]]; then
> +        HOME=$(mktemp -d "$NIX_BUILD_TOP/home.XXXX")

This is actually a good point too, updated.
