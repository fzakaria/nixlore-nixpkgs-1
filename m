From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-netlib: pin boost, unbreak
Date: Sun, 04 May 2025 11:18:56 +0000
Message-ID: <403979.c2849155934@nixpkgs.nixlore.dev>
In-Reply-To: <403979@nixpkgs.nixlore.dev>
References: <403979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403979#issuecomment-2849155934
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes build on glibc, but it appears the boost error was masking a breakage that crept in with the libcxx 19 related to its removal of the base template of `std::char_traits`. Upstream does not look very actively maintained :(

(observed failure on macos 12 x86_64 & aarch64-linux `pkgsLLVM`: `error: implicit instantiation of undefined template 'std::char_traits<unsigned int>'`)
