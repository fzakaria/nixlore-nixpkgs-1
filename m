From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/generic.nix: Fix CONFIG_RUST
Date: Fri, 03 May 2024 21:26:04 +0000
Message-ID: <308763.c2093784687@nixpkgs.nixlore.dev>
In-Reply-To: <308763@nixpkgs.nixlore.dev>
References: <308763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308763#issuecomment-2093784687
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wondering if we need to go back to optionalAttrs, since older kernels probably won't recognise CONFIG_RUST

If someone needs an even older kernel, we could condition it on the kernel version, which I think is readily available at this point, unlike `withRust`, which evaluates the kernel patches.

```diff
-CONFIG_RUST = if withRust then "y" else "n";
+CONFIG_RUST = optionalAttrs (isNotAncient version) (if withRust then "y" else "n");
```
