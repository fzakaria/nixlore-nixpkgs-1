From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql/citus: fix syscall filter and add test
Date: Sun, 09 Feb 2025 23:16:31 +0000
Message-ID: <379769.rc1948265171@nixpkgs.nixlore.dev>
In-Reply-To: <379769.rc1947157069@nixpkgs.nixlore.dev>
References: <379769@nixpkgs.nixlore.dev> <379769.rc1947157069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379769#discussion_r1948265171
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/citus.nix b/nixos/tests/postgresql/citus.nix

This also makes me think: I wonder if the hardening should be made more configurable in the module? It seems like extensions could easily hit a blocked syscall after an update and this was difficult to debug for me because there were no logs—I only looked at hardening options because postgresql started fine when run manually.
