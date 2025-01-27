From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.0 -> 0.6.2
Date: Mon, 27 Jan 2025 22:50:44 +0000
Message-ID: <375874.c2617063131@nixpkgs.nixlore.dev>
In-Reply-To: <375874@nixpkgs.nixlore.dev>
References: <375874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375874#issuecomment-2617063131
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace shows is was writing to:

`/build/2ghcn16mf9hn8rbi1hdhscg9ivwih7bq-source/target/dx/penguin_nurse/release/web/public/wasm-bindgen/penguin_nurse_bg.wasm`

But then it tries reading from:

`/build/2ghcn16mf9hn8rbi1hdhscg9ivwih7bq-source/target/dx/penguin_nurse/release/web/public/wasm/penguin_nurse_bg.wasm`

Which of course doesn't exist.

Some how this is only a problem when building with "--release", and occurs when building outside a flake also.

i.e.

```
rm -rf target
dx build --platform web
dx build --platform web --release
```

The first build command works, the second fails.
