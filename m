From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicorn: fix build on riscv
Date: Mon, 25 Dec 2023 15:26:29 +0000
Message-ID: <275084.c1869026626@nixpkgs.nixlore.dev>
In-Reply-To: <275084@nixpkgs.nixlore.dev>
References: <275084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275084#issuecomment-1869026626
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this get reproduced? I'm happy to backport it.

I was using cross compilation (building `.#pkgsCross.riscv64.unicorn`), in short the proper fix would be to add `-latomic` to linker flag in upstream cmake files whenever the host platform requires it.
