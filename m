From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: fix darwin builds
Date: Wed, 30 Oct 2024 07:51:21 +0000
Message-ID: <352305.rc1822053880@nixpkgs.nixlore.dev>
In-Reply-To: <352305.patch.32abce05f165@nixpkgs.nixlore.dev>
References: <352305@nixpkgs.nixlore.dev> <352305.patch.32abce05f165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352305#discussion_r1822053880
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -30,15 +30,16 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      llvmPackages.libcxx
>      llvmPackages.libunwind
> -    musl

Still not sure why it was here. A few packages mention it - for example:
```
lib/node_modules/.pnpm/@types+node@20.8.3/node_modules/@types/node/ts4.8/fs.d.ts:         * On Linux, when Node.js is linked against musl libc, the procfs file system must
```
But it doesn't look like the nixos version is using musl at all.
