From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Tue, 04 Feb 2025 09:14:48 +0000
Message-ID: <302688.c2633305274@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-2633305274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, then I will have git' = git.override { openssh = opensshWithKerberos; }, but next thing I'll have to do is pass' = pass.override { git = git'; } and so on and so forth. It'll just keep spiraling out of control this way with extra overrides everywhere.

The problem is probably here that pass is forcing it's version of git onto PATH. It should suffix PATH instead of prefixing.

Edit: yep https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/pass/default.nix#L143
