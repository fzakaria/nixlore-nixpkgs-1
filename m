From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] base91: init at 0.1.0
Date: Fri, 23 May 2025 12:48:24 +0000
Message-ID: <409224.c2904315565@nixpkgs.nixlore.dev>
In-Reply-To: <409224@nixpkgs.nixlore.dev>
References: <409224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409224#issuecomment-2904315565
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build on macOS ([log](https://github.com/FedericoSchonborn/nixpkgs-review-gha/actions/runs/15210468777/job/42783186954#step:7:246)) as its `stdenv` uses Clang instead of GCC ([Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#sec-darwin)), consider adding `CC=cc` to `makeFlags` or change `meta.platforms` to `lib.platforms.linux` if you don't care about supporting macOS.
