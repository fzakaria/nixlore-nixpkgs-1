From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Test the perf impact of inheriting from lib
Date: Sat, 11 Nov 2023 17:26:54 +0000
Message-ID: <266886.c1806871334@nixpkgs.nixlore.dev>
In-Reply-To: <266886@nixpkgs.nixlore.dev>
References: <266886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266886#issuecomment-1806871334
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect any difference in performance to be swamped by statistical noise from the instantiation and concurrent processes running on the machine that evaluates it.
This needs to be tested with a tool like `bench` in a controlled environment. Maybe running `nix-instantiate` with `--readonly-mode` helps a bit.
Perhaps a better way to confirm the effectiveness of such a refactor wrt time is to create a microbenchmark using `lib` functions instead.
