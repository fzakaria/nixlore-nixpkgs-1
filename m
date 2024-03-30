From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages_{5,6}.miopen: fix test builds by linking gtest
Date: Sat, 30 Mar 2024 00:18:02 +0000
Message-ID: <300079.c2027839540@nixpkgs.nixlore.dev>
In-Reply-To: <300079@nixpkgs.nixlore.dev>
References: <300079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300079#issuecomment-2027839540
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never used `substitueAll` so far, so bare with me. The way I read this you are replacing two instances of `gtest_main`with `@gtest@/lib/libgtest.so @gtest@/lib/libgtest_main.so` and then with `${gtest}/lib/libgtest.so ${gtest}/lib/libgtest_main.so`

Have you considered using `substituteInPlace` with the `--replace-fail` argument to go from `gtest_main` to `${gtest}/lib/libgtest.so ${gtest}/lib/libgtest_main.so` in one step?
