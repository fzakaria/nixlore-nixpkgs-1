From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Sun, 14 Jul 2024 11:43:46 +0000
Message-ID: <326819.c2227315434@nixpkgs.nixlore.dev>
In-Reply-To: <326819@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#issuecomment-2227315434
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the same packages as in https://github.com/NixOS/nixpkgs/pull/320597#issuecomment-2183364511 again. `libxcrypt`, `pcre` and `llvm` fail the same way as they did there, and I worked around by disabling shadowstack. Unfortunately, LLVM still does not build because `ld.gold` segfaults (no "control protection" messages in dmesg, but the build succeeds outside of `pkgsExtraHardening`…).
