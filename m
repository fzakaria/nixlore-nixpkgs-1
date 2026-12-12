From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: albert
Date: Sat, 12 Dec 2026 16:16:14 +0000
Message-ID: <601191.c7655375327@nixpkgs.nixlore.dev>
In-Reply-To: <601191@nixpkgs.nixlore.dev>
References: <601191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601191#issuecomment-7655375327
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > /build/source/include/albert/item.h:19:21: warning: inlining failed in call to 'albert::Action::~Action() noexcept': call is unlikely and code size would grow [-Winline]
 >    19 | class ALBERT_EXPORT Action final
 >       |                     ^~~~~~
 > /build/source/src/app/triggersqueryhandler.cpp:48:1: note: called from here
 >    48 | }
 >       | ^

I didn't hit this with the newest branches and instead encountered [this issue](https://github.com/albertlauncher/albert/issues/1660), which I'm fixing here in https://github.com/NixOS/nixpkgs/pull/601413 and upstream in https://github.com/albertlauncher/albert/pull/1661. With that, albert compiles again on unstable and nixos-26.11.
