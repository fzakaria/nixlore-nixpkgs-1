From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2024.4.0 -> 2024.4.5
Date: Tue, 23 Apr 2024 20:12:35 +0000
Message-ID: <305819.c2073363321@nixpkgs.nixlore.dev>
In-Reply-To: <305819@nixpkgs.nixlore.dev>
References: <305819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305819#issuecomment-2073363321
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like darwin tests are failing. I'll need to investigate.

Edit:
Actually, the problem is only on x86_64-darwin:
```bash
---- config::config_file::mise_toml::tests::test_remove_plugin stdout ----
thread 'config::config_file::mise_toml::tests::test_remove_plugin' panicked at src/config/config_file/mise_toml.rs:1094:10:
called `Result::unwrap()` on an `Err` value: failed write: /tmp/.mise.toml
Caused by:
    Permission denied (os error 13)
```
Can this be a problem with the runner? I see those tests were there for a long time and passed in Nix before.
The previous test writes the same file and it also fails with the same error, but on aarch64-darwin both tests work 🤔
