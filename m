From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canExecute from aarch64-darwin should be true for x86_64-darwin
Date: Sat, 28 Dec 2024 00:45:17 +0000
Message-ID: <365772.c2564120156@nixpkgs.nixlore.dev>
In-Reply-To: <365772@nixpkgs.nixlore.dev>
References: <365772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365772#issuecomment-2564120156
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented it several times in the emulator framework using `arch` to invoke Rosetta 2, but it feels pointless because only a few things use it.

I don’t think `canExecute` should return true in this situation because aarch64-darwin can’t run x86_64-darwin binaries natively. It would be like returning true on Linux when binfmt-misc is set up for the target architecture.
