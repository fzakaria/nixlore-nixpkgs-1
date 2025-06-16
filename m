From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.shiboken2: reverse dependencies have to use python312
Date: Mon, 16 Jun 2025 20:40:42 +0000
Message-ID: <417345.c2978061716@nixpkgs.nixlore.dev>
In-Reply-To: <417345@nixpkgs.nixlore.dev>
References: <417345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417345#issuecomment-2978061716
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SuperQT depends on pyside2 -> shiboken:
https://github.com/NixOS/nixpkgs/blob/ee930f9755f58096ac6e8ca94a1887e0534e2d81/pkgs/development/python-modules/superqt/default.nix#L47
However it is marked optional - can we just disable pyside2 for python 3.13+ on superqt?

Otherwise, these might go wonky:
https://github.com/NixOS/nixpkgs/blob/ee930f9755f58096ac6e8ca94a1887e0534e2d81/pkgs/by-name/li/linien-gui/package.nix#L41
https://github.com/NixOS/nixpkgs/blob/ee930f9755f58096ac6e8ca94a1887e0534e2d81/pkgs/by-name/ty/typstwriter/package.nix#L26
