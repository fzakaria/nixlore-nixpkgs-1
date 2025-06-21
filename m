From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgs.linuxPackages_testing
Date: Sat, 21 Jun 2025 20:05:24 +0000
Message-ID: <415981.c2993749194@nixpkgs.nixlore.dev>
In-Reply-To: <415981@nixpkgs.nixlore.dev>
References: <415981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415981#issuecomment-2993749194
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because the bcachefs module wants to build poly1305 in the initrd, but this was removed in 6.16-rc1. 6.15 switched to the kernel crypto libraries. I've opened https://github.com/NixOS/nixpkgs/pull/418829
