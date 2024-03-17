From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 17 Mar 2024 19:38:52 +0000
Message-ID: <275701.rc1527599935@nixpkgs.nixlore.dev>
In-Reply-To: <275701.patch.137f434a9dcc@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev> <275701.patch.137f434a9dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#discussion_r1527599935
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests/test_environments/test_python.py b/pkgs/development/interpreters/python/tests/test_environments/test_python.py
> @@ -38,7 +38,7 @@ def test_site_prefix(self):
>  
>      @unittest.skipIf(IS_PYPY or sys.version_info.major==2, "Python 2 does not have base_prefix")
>      def test_base_prefix(self):
> -        if IS_VENV or IS_NIXENV or IS_VIRTUALENV:
> +        if IS_VENV or IS_VIRTUALENV:

This is the motivation for this whole PR: a nix environment shouldn't appear to be a venv.
