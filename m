From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sun, 28 Apr 2024 09:42:43 +0000
Message-ID: <307184.c2081412888@nixpkgs.nixlore.dev>
In-Reply-To: <307184@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#issuecomment-2081412888
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've accounted for everything that was known (and mentioned in the other thread https://github.com/NixOS/nixpkgs/pull/305876).

Most recent update:
* For versions before 16, merge the two archive files with `ar`.
* Fix the cc-wrapper tests.
* Update PR title / commit message.
* Do the merging differently if `cxxabi != null`.
* Move the `LIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY` flag from `cxxabiCMakeFlags` to `cxxCMakeFlags`. It relates to the ABI but it is a `libcxx` flag.
