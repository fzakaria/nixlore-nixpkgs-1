From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS kmod panic in initrd on `armv7l-linux` (regression)
Date: Wed, 08 Jan 2025 00:46:49 +0000
Message-ID: <370751.c2576492000@nixpkgs.nixlore.dev>
In-Reply-To: <370751@nixpkgs.nixlore.dev>
References: <370751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370751#issuecomment-2576492000
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With some guesswork, I found that the issue was introduced in dd80ca4d00c685ad1df5d312d1a6fc9e02265539. Adding `zerocallusedregs` to `hardeningDisable` for ZFS fixes the panic.

@risicle What are the right next steps here?
