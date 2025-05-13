From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages: unbreak packages that no longer seem to be broken
Date: Tue, 13 May 2025 20:29:57 +0000
Message-ID: <406692.rc2087583952@nixpkgs.nixlore.dev>
In-Reply-To: <406692.rc2087571025@nixpkgs.nixlore.dev>
References: <406692@nixpkgs.nixlore.dev> <406692.rc2087571025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406692#discussion_r2087583952
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysptk/default.nix b/pkgs/development/python-modules/pysptk/default.nix
> @@ -31,6 +31,7 @@ buildPythonPackage rec {
>      decorator
>      numpy
>      scipy
> +    setuptools

Claude Code argued for adding this after it did a manual import test in a `nix-shell` that failed. It traced the requirement to this file in the package, https://github.com/r9y9/pysptk/blob/master/pysptk/util.py, which imports `pkg_resources` from `setuptools`.

It claimed that this isn't caught by the build time import check test since `setuptools` is in the environment for that, but isn't always guaranteed to be in the environment when someone is using the package. I don't know that much about how Python packaging works in `nixpkgs`, but I was convinced.

Let me know if I should revert this change.
