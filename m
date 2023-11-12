From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Test the perf impact of inheriting from lib
Date: Sun, 12 Nov 2023 01:40:50 +0000
Message-ID: <266886.c1806970056@nixpkgs.nixlore.dev>
In-Reply-To: <266886@nixpkgs.nixlore.dev>
References: <266886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266886#issuecomment-1806970056
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> instead of improving our compiler/interpreter so it does that work for us.

Have you considered that this is a space vs time trade-off, and we have a lot of code that isn't library code in the hot path? Should those thunks have larger closures just so that we can save a couple nanoseconds when we *maybe* need something for the second time?
