From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.3.0 -> 4.0.0
Date: Mon, 07 Apr 2025 15:06:26 +0000
Message-ID: <395139.c2783665273@nixpkgs.nixlore.dev>
In-Reply-To: <395139@nixpkgs.nixlore.dev>
References: <395139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395139#issuecomment-2783665273
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved from using `setup.py` to `pyproject.toml` - you might want to have a look at the `buildPythonPackage`/`buildPythonApplication` docs https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md, specifically the `pyproject` option.

Probably also worthwhile to use just `python3Packages` rather than `python311Packages` - this will use whatever python3 version is default in nixpkgs, and means we'll automatically build with new python versions as they are released. Upstream claims to support all versions >3.8 so this should be fine.
