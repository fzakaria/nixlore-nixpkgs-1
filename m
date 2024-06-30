From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imhex: 1.33.2 -> 1.35.3; fix RUNPATH and formatting
Date: Sun, 30 Jun 2024 01:44:04 +0000
Message-ID: <323501.c2198398716@nixpkgs.nixlore.dev>
In-Reply-To: <323501@nixpkgs.nixlore.dev>
References: <323501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323501#issuecomment-2198398716
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't repro, on sway, on NixOS 🤷 Someone else can dig I guess.

I'm sorry, I wasn't very clear. I didn't mean that I am experiencing the `dlopen` failure after applying your PR.

My point was that your PR contains a fix for #309532 but your fix would only work for `imhex`. However, the underlying root cause for that issue is a problem in `glfw`, which means that the issue should not be fixed in `imhex` but rather in `glfw` so that it is fixed once and for all, for every program that uses `glfw`, not just `imhex`.
