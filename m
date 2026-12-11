From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/rustc-wrapper: Enforce -crt-static and link-self-contained=no on dynamic musl
Date: Fri, 11 Dec 2026 19:12:31 +0000
Message-ID: <591914.c7631758906@nixpkgs.nixlore.dev>
In-Reply-To: <591914@nixpkgs.nixlore.dev>
References: <591914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591914#issuecomment-7631758906
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rust-lang/rust/pull/159145#issuecomment-5456502287 is some further justification for never doing self-contained linking. I'm for it, so don't hold up this change on the following, but: I wonder if the root problem here is respecting .cargo/config.toml at all. We regularly encounter weird compiler flags set for targets according to some specific use case of the developer, that are not correct when building for a general purpose distribution. I'm not sure much of value would be lost if we removed it by default for all packages.
