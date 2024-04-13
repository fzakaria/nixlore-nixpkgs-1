From: "mgunyho" <mgunyho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tere: 1.5.0 -> 1.5.1-unstable-2024-04-01
Date: Sat, 13 Apr 2024 20:52:44 +0000
Message-ID: <298527.c2053758845@nixpkgs.nixlore.dev>
In-Reply-To: <298527@nixpkgs.nixlore.dev>
References: <298527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298527#issuecomment-2053758845
X-GitHub-Login: mgunyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that test creates a temporary folder and then tries to place a file in it, apparently the filesystem is read-only and that's why it's failing. It's weird that creating the temp folder succeeds though. But yeah, it can be skipped with `--skip first_run_prompt_accept` as mentioned. I suggest skipping that test only for this platform if possible, just to be sure.
