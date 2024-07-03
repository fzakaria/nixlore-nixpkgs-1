From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nireports: init at 23.2.1
Date: Wed, 03 Jul 2024 22:35:11 +0000
Message-ID: <317618.rc1664881477@nixpkgs.nixlore.dev>
In-Reply-To: <317618.patch.959c312ad07a@nixpkgs.nixlore.dev>
References: <317618@nixpkgs.nixlore.dev> <317618.patch.959c312ad07a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317618#discussion_r1664881477
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nireports/default.nix b/pkgs/development/python-modules/nireports/default.nix

Tests on python311 fail 50% of the time, while creating different tmp files. Looks like they don't work asynchronously. Specifically `test_reportlets.py` while importing `templateflow` on line 34. I have `NIX_BUILD_CORE = 8`.
