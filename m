From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.r8168: 8.053.00 -> 8.055.00
Date: Fri, 27 Jun 2025 20:35:29 +0000
Message-ID: <361629.c3014294577@nixpkgs.nixlore.dev>
In-Reply-To: <361629@nixpkgs.nixlore.dev>
References: <361629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361629#issuecomment-3014294577
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Upstream][1]:
> GBE Ethernet LINUX driver r8168 for kernel up to 6.12	8.055.00	2025/02/03

So, also following changes should be made:

```diff
-    broken = lib.versionAtLeast kernel.modDirVersion "6.9";
+    broken = lib.versionAtLeast kernel.modDirVersion "6.13";
```

Build compleates without errors with `nixpkgs-unstable` and `linux==6.12`.

@wolfgangwalther, could you please make these changes and merge the PR?

[1]: https://www.realtek.com/Download/List?cate_id=584
