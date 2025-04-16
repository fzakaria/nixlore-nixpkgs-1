From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook: set cargo target linker via env
Date: Wed, 16 Apr 2025 20:11:35 +0000
Message-ID: <389204.c2810652129@nixpkgs.nixlore.dev>
In-Reply-To: <389204@nixpkgs.nixlore.dev>
References: <389204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389204#issuecomment-2810652129
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of these environmental variables are necessary, not for cargo but for crates like `cc-rs`, `pkg-config`, `bindgen`, etc.

Also is there any reason why we're trying to configure `linker` and `rustflags` through `.cargo/config.toml` instead of env vars? We should pick one way or the other and in my opinion it's cleaner to do it through env vars than trying to plain-text template toml.
