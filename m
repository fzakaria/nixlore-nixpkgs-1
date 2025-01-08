From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Wed, 08 Jan 2025 10:29:45 +0000
Message-ID: <355486.c2577330645@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2577330645
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The annoying thing about the `DEVELOPER_DIR=` workaround is that you can't just add it to your `.envrc` in some cases. If you're working with `clang` (e.g., through Go linking), you'll get an error:

```text
Multiple conflicting values defined for DEVELOPER_DIR_aarch64_apple_darwin
Existing value is
Attempting to set to /nix/store/2y71rl5mnazwnpwpcq07xx97jl7sy5lh-apple-sdk-11.3 via DEVELOPER_DIR
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
