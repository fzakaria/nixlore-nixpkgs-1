From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.189.5 -> 0.190.6
Date: Thu, 12 Jun 2025 08:37:54 +0000
Message-ID: <416071.c2965663585@nixpkgs.nixlore.dev>
In-Reply-To: <416071@nixpkgs.nixlore.dev>
References: <416071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416071#issuecomment-2965663585
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails:
```
       >    Compiling util v0.1.0 (/build/source/crates/util)
       > error[E0658]: use of unstable library feature `anonymous_pipe`
       >   --> crates/util/src/shell_env.rs:79:32
       >    |
       > 79 |     let (mut reader, writer) = std::io::pipe()?;
       >    |                                ^^^^^^^^^^^^^
       >    |
       >    = note: see issue #127154 <https://github.com/rust-lang/rust/issues/127154> for more information
```
Edit: requires Rust 1.87, so waiting for #407444 to reach master
