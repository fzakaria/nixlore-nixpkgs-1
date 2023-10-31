From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.polars: 0.18.13 -> 0.19.12
Date: Tue, 31 Oct 2023 11:52:03 +0000
Message-ID: <264373.c1787065613@nixpkgs.nixlore.dev>
In-Reply-To: <264373@nixpkgs.nixlore.dev>
References: <264373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264373#issuecomment-1787065613
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're substituting the vendored jemalloc with our own, but forgetting [a crucial piece of configuration](https://github.com/pola-rs/polars/blob/d4c56a2ad4aa9768b901f890c420f2982aabd5b6/py-polars/Cargo.toml#L95-L96):
```
[target.'cfg(all(target_os = "linux", not(use_mimalloc)))'.dependencies]
jemallocator = { version = "0.5", features = ["disable_initial_exec_tls"] }
```
