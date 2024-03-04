From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: don't set -march for overridden target
Date: Mon, 04 Mar 2024 20:55:07 +0000
Message-ID: <291901.c1977437461@nixpkgs.nixlore.dev>
In-Reply-To: <291901@nixpkgs.nixlore.dev>
References: <291901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291901#issuecomment-1977437461
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really have any capacity/ability to investigate Darwin, I'm afraid.  I see that the Swift build involves building and wrapping its own Clang.  Before, -march wasn't set on aarch64-darwin at all, because GCC and Clang's system names are incompatible.  Now it is set, but only for Clang.  We could revert to not setting it on aarch64-darwin at all, but it seems a shame to do that when it only seems to cause problems for Swift…
