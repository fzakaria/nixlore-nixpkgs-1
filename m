From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Fri, 31 Jan 2025 17:24:26 +0000
Message-ID: <370869.rc1937642804@nixpkgs.nixlore.dev>
In-Reply-To: <370869.rc1937639525@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev> <370869.rc1937639525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#discussion_r1937642804
X-GitHub-Login: drupol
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

It hasn't been suggested during the month this PR has been opened, so no.
That said, while implementing that hook this morning, I had an issue because of that if condition. I removed it in https://github.com/NixOS/nixpkgs/pull/378110/commits/62d4ca6101ac9644331c4d7edfb408569c6ed86a
