From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc: 2.26.4660.102 -> 2.29.5268.102
Date: Sat, 20 Jan 2024 23:09:50 +0000
Message-ID: <282148.c1902358416@nixpkgs.nixlore.dev>
In-Reply-To: <282148@nixpkgs.nixlore.dev>
References: <282148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282148#issuecomment-1902358416
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pineapplehunter I don't mind loosing aarch64-linux support but I am a bit concerned about buildBazelPackage, its not very widely used, it's not event mentioned in nixpkgs manual.

maybe @NickCao ~@wegank~ (I have no idea) can comment on its usage

@pineapplehunter as for access to aarch64-linux, if you run nixos you can use qemu to allow running aarch64-linux
`
boot.binfmt.emulatedSystems = [ "aarch64-linux" ]
`

then `nix-build -A ibus-engines.mozc --argstr system aarch64-linux`
