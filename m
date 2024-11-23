From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixt
Date: Sat, 23 Nov 2024 06:50:14 +0000
Message-ID: <358329.c2495371712@nixpkgs.nixlore.dev>
In-Reply-To: <358329@nixpkgs.nixlore.dev>
References: <358329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358329#issuecomment-2495371712
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixt can only build upon NixOS/nix, not lix. Are you overriding `nix` package to `lix` in your system?

Also CC @Aleksanaa, @Mic92 , I think the error comes from:

```diff
 inherit (callPackages ../development/tools/language-servers/nixd {
    llvmPackages = llvmPackages_16;
-    nix = nixVersions.nix_2_19;
  }) nixf nixt nixd;
```

how about:


```diff
 inherit (callPackages ../development/tools/language-servers/nixd {
    llvmPackages = llvmPackages_16;
-    nix = nixVersions.nix_2_19;
+    nix = nixVersions.nix_2_24;
  }) nixf nixt nixd;
```
