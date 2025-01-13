From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Mon, 13 Jan 2025 15:30:18 +0000
Message-ID: <370869.rc1913382022@nixpkgs.nixlore.dev>
In-Reply-To: <370869.patch.f8110737aeed@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev> <370869.patch.f8110737aeed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#discussion_r1913382022
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh b/pkgs/build-support/setup-hooks/writable-tmpdir-as-home.sh
> @@ -0,0 +1,14 @@
> +# shellcheck shell=bash
> +# This setup hook set the HOME environment variable to a writable directory.
> +
> +export HOME
> +
> +writableTmpDirAsHome () {
> +    if [[ ! -w "$HOME" ]]; then
> +        HOME=$(mkdir -p "$NIX_BUILD_TOP/.home")

```sh
HOME="$NIX_BUILD_TOP/.home"
mkdir -p $HOME
```
because mkdir has no output
