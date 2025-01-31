From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Fri, 31 Jan 2025 17:22:53 +0000
Message-ID: <370869.rc1937641167@nixpkgs.nixlore.dev>
In-Reply-To: <370869.patch.f8110737aeed@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev> <370869.patch.f8110737aeed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#discussion_r1937641167
X-GitHub-Login: SuperSandro2000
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

If we name the hook "writable" shouldn't it also call chmod +w or so to make sure it is writable? Right now with the wrong umask it isn't
