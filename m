From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.highctidh: init at 1.0.2025051200
Date: Tue, 29 Apr 2025 15:27:53 +0000
Message-ID: <402850.rc2066825296@nixpkgs.nixlore.dev>
In-Reply-To: <402850@nixpkgs.nixlore.dev>
References: <402850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402850#discussion_r2066825296
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highctidh/package.nix b/pkgs/by-name/hi/highctidh/package.nix

This shouldn't go to `pkgs/by-name` since it's a python library. Instead, it needs to go to `pkgs/development/python-modules` and be called from `pkgs/top-level/python-packages.nix` ([see docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#building-packages-and-applications-building-packages-and-applications)):

> The preferred location for library expressions is in `pkgs/development/python-modules`. It is important that these packages are called from `pkgs/top-level/python-packages.nix` and not elsewhere, to guarantee the right version of the package is built.
