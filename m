From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Sat, 08 Feb 2025 20:07:27 +0000
Message-ID: <370869.rc1947939618@nixpkgs.nixlore.dev>
In-Reply-To: <370869.patch.f8110737aeed@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev> <370869.patch.f8110737aeed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#discussion_r1947939618
X-GitHub-Login: bjornfor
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

I worry that this will [break](https://github.com/nixos/nixpkgs/issues/189691) when run under nix-shell. Can we use something other than $NIX_BUILD_TOP please? (Or define a new env var for where the build actually happens, which is also valid in nix-shell?)
