From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages_{5,6}.miopen: fix test builds by linking gtest
Date: Sat, 30 Mar 2024 15:59:50 +0000
Message-ID: <300079.c2028175856@nixpkgs.nixlore.dev>
In-Reply-To: <300079@nixpkgs.nixlore.dev>
References: <300079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300079#issuecomment-2028175856
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, I see at HEAD in MIOpen the line is
>
> ```
> target_link_libraries(${TEST_NAME} GTest::gtest GTest::gtest_main MIOpen ${Boost_LIBRARIES} hip::host $<BUILD_INTERFACE:roc::rocblas>)
> ```
>
> the substitution proposed will silently succeed, I think, but yield something broken. Maybe adding a leading space before "gtest_main" and the replacement patterns would guard against this.

That sounds like a good change to me.
