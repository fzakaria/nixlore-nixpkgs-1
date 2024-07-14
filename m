From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cot: mark as broken on Python 3.12 or superior
Date: Sun, 14 Jul 2024 14:01:57 +0000
Message-ID: <326930.rc1677141533@nixpkgs.nixlore.dev>
In-Reply-To: <326930.rc1677126273@nixpkgs.nixlore.dev>
References: <326930@nixpkgs.nixlore.dev> <326930.rc1677126273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326930#discussion_r1677141533
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
> @@ -85,5 +85,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/glennmatthews/cot";
>      license = licenses.mit;
>      maintainers = with maintainers; [ evanjs ];
> +    broken = !pythonOlder "3.12"; # Does not build

1. The "more verbose explanation" I can think is just copy-paste the error log - a stack trace of functions that were probably removed in Python 3.12. I do not believe it would be so informative.
2. This package still works with a previous minor version of Python. It does not need to be removed right now.
3. Being a leaf package does not look a sufficient reason to completely drop a package.

On the other hand I believe this package has a minor CVE: https://github.com/glennmatthews/cot/pull/86
