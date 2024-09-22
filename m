From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli
Date: Sun, 22 Sep 2024 10:13:25 +0000
Message-ID: <339576.c2366563236@nixpkgs.nixlore.dev>
In-Reply-To: <339576@nixpkgs.nixlore.dev>
References: <339576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339576#issuecomment-2366563236
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While [bitwarden-cli 2024.9.0](https://github.com/bitwarden/clients/releases/tag/cli-v2024.9.0) has been released recently, updating the nixpkgs to that version unfortunately does not fix the build issue.

Looking at the error message it seems that `perl` is missing form the dependencies and alas adding `perl` to the `nativeBuildInputs` fixes the build error described above.

Regrettably another build issue surfaces when building on `aarch64-darwin`

```
> npm error fatal error: /nix/store/6hkvz0l4pwbmas1ccsykcyncrjk2xn2h-cctools-1010.6/bin/lipo: /private/tmp/nix-build-bitwarden-cli-2024.9.0.drv-0/validation-043e26/validation-x86_64.out and /private/tmp/nix-build-bitwarden-cli-2024.9.0.drv-0/validation-e29541/validation-arm64.out have the same architectures (arm64) and can't be in the same fat output file
> npm error clang-16: error: lipo command failed with exit code 1 (use -v to see invocation)
```
