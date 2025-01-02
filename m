From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: fix clang-19 build
Date: Thu, 02 Jan 2025 11:53:13 +0000
Message-ID: <370176.c2567660871@nixpkgs.nixlore.dev>
In-Reply-To: <370176@nixpkgs.nixlore.dev>
References: <370176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370176#issuecomment-2567660871
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for checking! While I agree that using `<complex>` would be better as a final goal, I think it would be better to have upstream review of such a big change. I will try to think if there are even less invasive alternatives than your solution.

for clang-19 I initially just added a compiler flag `-D_LIBCPP___FWD_COMPLEX_H` which prevented the conflicting include file from getting parsed.

https://github.com/llvm/llvm-project/blob/main/libcxx/include/__fwd/complex.h
