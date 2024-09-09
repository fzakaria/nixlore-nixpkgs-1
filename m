From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: drop gnome2.GConf dependency
Date: Mon, 09 Sep 2024 01:48:55 +0000
Message-ID: <340633.c2336957059@nixpkgs.nixlore.dev>
In-Reply-To: <340633@nixpkgs.nixlore.dev>
References: <340633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340633#issuecomment-2336957059
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know why `gnome2.GConf` was included in the first place, what in particular required it (it was added in #8299, though I didn't see any mention/discussion of GConf)? Are you confident that it's no longer needed by any games or by steam? Have you tested this change to ensure that nothing is broken by its removal?

If GConf is still required by something (and I haven't yet seen evidence to the contrary; it's common for software to be relied on long after it's end of life), then it seems to me that the best course of action would be to manually override the compiler version for ORBit to `gcc_13` so that it still compiles and is usable, thus allowing GConf to remain.

However, I should probably mention that I'm not familiar with steam, nor the general c/c++ ecosystem, so it's entirely possible that I've missed something important.
