From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haven-cli: 3.0.7 -> 3.3.4
Date: Tue, 21 May 2024 19:56:00 +0000
Message-ID: <313229.c2123341658@nixpkgs.nixlore.dev>
In-Reply-To: <313229@nixpkgs.nixlore.dev>
References: <313229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313229#issuecomment-2123341658
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it seems that aarch64-darwin build of hanvend is broken.

It randomly crashes on startup and sometimes doesn't crash at all.

I think it's because of this warning (thrown by havend):
`libunbound was not built with threads enabled - crashes may occur`

And yes, unbound on aarch64-darwin is built without threading support.

https://hydra.nixos.org/build/258917101/nixlog/1 (unbound build log)
```
checking whether pthreads work with -pthread... no
checking for the pthreads library -lpthreads... no
checking whether pthreads work without any flags... no
checking whether pthreads work with -Kthread... no
checking whether pthreads work with -kthread... no
checking for the pthreads library -llthread... no
checking whether pthreads work with -pthread... no
checking whether pthreads work with -pthreads... no
checking whether pthreads work with -mthreads... no
checking for the pthreads library -lpthread... no
checking whether pthreads work with --thread-safe... no
checking whether pthreads work with -mt... no
checking for pthread-config... no
```
