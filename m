From: "tukanoidd" <tukanoidd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts broken for some applications
Date: Tue, 03 Sep 2024 14:46:33 +0000
Message-ID: <338933.c2326720554@nixpkgs.nixlore.dev>
In-Reply-To: <338933@nixpkgs.nixlore.dev>
References: <338933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338933#issuecomment-2326720554
X-GitHub-Login: tukanoidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i am more disappointed by the fact nixpkgs doesn't have some process in place to catch mistakes like this. and mistakes like this isn't even that subtle. (well, maybe things like this is actually much harder to catch than it seems on the surface. i am not involved in nixpkgs development, so please correct me.)
> 
> personally, since i started using `nixos-unstable`, on average i have had easy-to-catch bugs like this around once per month. which feels way more frequent than it should be, and does erode my trust in nixpkgs.

Not involved either, just pure speculation, but i think it's just not feasible to have some kind of automated testing for these things because there are more than 100k packages, 10k module options + home-manager, which also interacts with nixpkgs for some things. And they all can be mix-and-matched in variaety of different configurations, which nobody can predict. The language itself is lazy-evaluated and doesn't have any static type safety that you could encode your logic with (lib.types are runtime-based and dont enforce any compile-time guarantees either, just fancy test "identity" functions from what I can gather) and get errors as soon as the code is not used properly (LSPs try to provide as much static typing as possible based on pre-evaluated nixpkgs, but that usually is not enough). Basically, everything is mostly runtime and configuration (in terms of personal preferences) - dependant, hard/impossible to automate (unless you can think of something, then you're only welcome to contribute and make everyone's lives easier!)
