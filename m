From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: use pyproject = true, use --replace-fail
Date: Mon, 14 Jul 2025 14:20:59 +0000
Message-ID: <424913.c3069797698@nixpkgs.nixlore.dev>
In-Reply-To: <424913@nixpkgs.nixlore.dev>
References: <424913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424913#issuecomment-3069797698
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like doing `python3Packages = self` in `python-modules.nix` breaks the splicing for `python3Packages.meson`.
(Note: it was broken even before this PR)

If I manually copy the contents of `pkgs/by-name/me/meson/package.nix` (the version where I fixed the splicing issue) to `pkgs/development/python-modules/meson/default.nix`, and make it into a normal python package, the splicing works.
