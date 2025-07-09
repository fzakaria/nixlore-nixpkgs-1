From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaf: add shell completions
Date: Wed, 09 Jul 2025 22:39:49 +0000
Message-ID: <423556.c3054316021@nixpkgs.nixlore.dev>
In-Reply-To: <423556@nixpkgs.nixlore.dev>
References: <423556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423556#issuecomment-3054316021
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compilation (`nix-build -A pkgsCross.aarch64-multiplatform.kaf`) is now fixed, but it still needs `installShellFiles` in `nativeBuildInputs`:

```
$ nix-build -A kaf
this derivation will be built:
  /nix/store/7fhpqrzs2c60d2vqjy3n25m4rnpxwbqw-kaf-0.2.13.drv
[...]
/nix/store/nlqc1vm5psq2jjr5df6z25gkxkfqbvxx-stdenv-linux/setup: line 269: installShellCompletion: command not found
error: builder for '/nix/store/7fhpqrzs2c60d2vqjy3n25m4rnpxwbqw-kaf-0.2.13.drv' failed with exit code 127;
```
