From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rust-crate: Allow missing `hostPlatform.extensions.sharedLibrary`
Date: Thu, 04 Jan 2024 16:11:45 +0000
Message-ID: <278679.c1877363982@nixpkgs.nixlore.dev>
In-Reply-To: <278679@nixpkgs.nixlore.dev>
References: <278679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278679#issuecomment-1877363982
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reference to `sharedLibrary` was added in this commit by @andir:

https://github.com/NixOS/nixpkgs/commit/0c50140da5bcc55c588ac64bfcedac4699a43711

The only usage is this ([search](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+path%3A%2F%5Epkgs%5C%2Fbuild-support%5C%2Frust%5C%2Fbuild-rust-crate%5C%2F%2F+LIB_EXT&type=code
)):

```
  if [ -e target/deps/lib$CRATE_NAME-$metadata$LIB_EXT ]; then
     EXTRA_LIB="$EXTRA_LIB --extern $CRATE_NAME=target/lib/lib$CRATE_NAME-$metadata$LIB_EXT"
  fi
```
