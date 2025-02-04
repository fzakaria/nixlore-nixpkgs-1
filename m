From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libuv
Date: Tue, 04 Feb 2025 12:43:10 +0000
Message-ID: <378438.c2633797902@nixpkgs.nixlore.dev>
In-Reply-To: <378438@nixpkgs.nixlore.dev>
References: <378438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378438#issuecomment-2633797902
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue also occurs in the `systemd-nspawn`-backed build isolation that is used for enterprise deployments of https://nixbuild.net. The reason is the same as for the OP, the CPU affinity is already set for the build. I think it is fair to disable the test, as https://github.com/NixOS/nixpkgs/pull/378448 does, since imposing non-affinity on all Nix builds feels too strong.
