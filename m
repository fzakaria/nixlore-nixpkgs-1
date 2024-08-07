From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.146.5 -> 0.147.2
Date: Wed, 07 Aug 2024 20:28:49 +0000
Message-ID: <333027.c2274292664@nixpkgs.nixlore.dev>
In-Reply-To: <333027@nixpkgs.nixlore.dev>
References: <333027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333027#issuecomment-2274292664
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error[E0277]: the trait bound `str: std::default::Default` is not satisfied
>   --> crates/gpui/src/shared_string.rs:14:28
>    |
> 14 |         Self(ArcCow::Owned(Arc::default()))
>    |                            ^^^ the trait `std::default::Default` is not implemented for `str`, which is required by `std::sync::Arc<_, _>: std::default::Default`
>    |
>    = help: the following other types implement trait `std::default::Default`:
>              &mut str
>              &str
>    = note: required for `std::sync::Arc<str>` to implement `std::default::Default`
> ```
That means the minimum Rust version for Zed is now 1.80, which luckily was already merged to staging-next
