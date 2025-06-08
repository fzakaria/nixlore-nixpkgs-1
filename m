From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add `glibcxxassertions` hardening flag
Date: Sun, 08 Jun 2025 12:33:49 +0000
Message-ID: <414987.c2954035023@nixpkgs.nixlore.dev>
In-Reply-To: <414987@nixpkgs.nixlore.dev>
References: <414987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414987#issuecomment-2954035023
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is because we don't currently have any nice mechanism to detect what c++ standard library a platform is using - and whether we're using clang or gcc is a poor approximation of this.

Can’t we check for libc++ by checking for `libcxx` being non-null in the wrapper?

Considering that it’s possible to use libc++ on Linux (which uses libstdc++ by default) and libstdc++ on Darwin (which uses libc++), the place to check would be in the wrapper (assuming it is desired to check and toggle these assertions on our off based on the target C++ stdlib).
