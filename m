From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Support systemd initrd
Date: Tue, 19 Mar 2024 02:47:42 +0000
Message-ID: <291750.c2005648979@nixpkgs.nixlore.dev>
In-Reply-To: <291750@nixpkgs.nixlore.dev>
References: <291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291750#issuecomment-2005648979
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius well that's what I mean. Ideally, systemd stage 1 would still support (most of) the same cmdline parameters (see: https://github.com/NixOS/nixpkgs/issues/170125). The `boot.debug1` one for instance equates to (sort of) `rd.systemd.unit=emergency.target` *((sort of))*, so it would be nice if we could somehow make that an alias. But we don't really have a way to say "if stage 1 fails, drop straight into a shell", which is the currently expected behavior of the ISO.
