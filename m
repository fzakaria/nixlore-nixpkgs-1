From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: use CARGO_BUILD_RUSTFLAGS
Date: Wed, 18 Oct 2023 10:25:53 +0000
Message-ID: <261727.c1768148494@nixpkgs.nixlore.dev>
In-Reply-To: <261727@nixpkgs.nixlore.dev>
References: <261727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261727#issuecomment-1768148494
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then we'd have to separately implement the same thing for Cargo, Meson, the kernel, who knows what else?

A wrapper or a builder setting these, whatever makes the most sense and avoids setting these globally. Otherwise we'll eventually be setting flags for dozens of other build systems that are irrelevant to what you're actually building. I think the same goes for CC flags which could probably go to the cc wrapper as well.
