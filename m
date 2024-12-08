From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Sun, 08 Dec 2024 10:56:10 +0000
Message-ID: <347965.c2525590063@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-2525590063
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, the state we had was nonsensical.  We had that path there already, but it was a dead-code fallback.  Furthermore I think the locale format rarely changes nowadays, and I trust the assertion that glibc handles the mismatch reasonably.  Also, 24.11 got branched off, and it helps that NixOS installations shouldn't be affected due to not having those paths.
