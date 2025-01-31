From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Fri, 31 Jan 2025 17:26:05 +0000
Message-ID: <370869.rc1937644802@nixpkgs.nixlore.dev>
In-Reply-To: <370869.rc1937641393@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev> <370869.rc1937641393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#discussion_r1937644802
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh b/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh
> @@ -0,0 +1,15 @@
> +# shellcheck shell=bash
> +# This setup hook set the HOME environment variable to a writable directory.
> +
> +export HOME
> +
> +writableTmpDirAsHome () {
> +    if [ ! -w "$HOME" ]; then
> +        HOME="$NIX_BUILD_TOP/.home"

It has been suggested to name it as such, I don't really have any preference.
