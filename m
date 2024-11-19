From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPypi: passthru pname, version and format
Date: Tue, 19 Nov 2024 12:20:01 +0000
Message-ID: <357204.c2485564264@nixpkgs.nixlore.dev>
In-Reply-To: <357204@nixpkgs.nixlore.dev>
References: <357204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357204#issuecomment-2485564264
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is preferable to overwrite the whole source, given that inheriting from the old fetcher breaks, when the original package migrates to another fetcher. This is a pretty common occurrence in the python package set.

I see you point, it's just that it's a pain to lookup all these attributes manually when maintaining a larger set of overrides (like https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/az/azure-cli/python-packages.nix). I can copy `version` from setup.py, but having to search for `format` and `src.pname` every time is really annoying.
