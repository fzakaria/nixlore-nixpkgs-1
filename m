From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-core: fix cargoDeps hash
Date: Sun, 23 Jun 2024 16:11:00 +0000
Message-ID: <321960.c2185099697@nixpkgs.nixlore.dev>
In-Reply-To: <321960@nixpkgs.nixlore.dev>
References: <321960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321960#issuecomment-2185099697
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the true reason is #321095, which moves `.cargo/config` to `.cargo/config.toml` before compressing the directory into a tarball. If my guess is true, I expect there will be a HUGE breakage, almost every rust package in Nixpkgs will be needed to change the hash.

I'll try to reproduce the hash change locally and see if it can be solved by reverting 3f7663c1d7cb0721ba5156364fc1d5c93674de15
