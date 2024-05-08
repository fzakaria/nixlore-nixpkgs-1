From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Wed, 08 May 2024 08:11:17 +0000
Message-ID: <307184.c2100001616@nixpkgs.nixlore.dev>
In-Reply-To: <307184@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#issuecomment-2100001616
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank
would be good to get this in for 24.05 https://github.com/NixOS/nixpkgs/issues/303285 as there are only one or two staging cycles left. don't think this would be considered a breaking change as it fixes a bug introduced in https://github.com/NixOS/nixpkgs/pull/292043 (which removed `-lc++abi` from `cc-wrapper` for `clang++` and thus changed the behaviour for linking static libs).

this change not only rectifies that bug but also fixes long standing bug `clang -x c++ -lc++ hello.cxx` for static linking ( https://github.com/NixOS/nixpkgs/pull/292043 fixed it for shared libs).
