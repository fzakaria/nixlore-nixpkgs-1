From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] LPCNet: 0.5 -> 0.5-unstable-2025-01-19
Date: Mon, 05 May 2025 12:26:22 +0000
Message-ID: <404338.c2850832134@nixpkgs.nixlore.dev>
In-Reply-To: <404338@nixpkgs.nixlore.dev>
References: <404338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404338#issuecomment-2850832134
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had some build failures on `aarch64-linux`. I'll look into those in an hour or so.

Yea I noticed these too. In #403639 @yzx9 added `sox` to `nativeCheckInputs` which fixed this issue, but when I checked whether every input is actually necessary on my x86_64-linux system, I got the impression it is not required. I tried to figure out why is it necessary only on aarch64-linux, and didn't manage to do so, even after looking at the CMake files:

https://github.com/drowe67/LPCNet/commit/0ed9aa9b583ede513b0bb724e93b65d5082671bb
