From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poco: 1.13.3 -> 1.14.1
Date: Sat, 15 Feb 2025 21:35:26 +0000
Message-ID: <369312.c2661115165@nixpkgs.nixlore.dev>
In-Reply-To: <369312@nixpkgs.nixlore.dev>
References: <369312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369312#issuecomment-2661115165
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating the build further, I found that the option

```nix
 configureFlags = [
   "--unbundled"
 ];
```

does not actually have any effect, as cmake is used to build this. [It was changed from a cmake flag to a configure flag a while back](https://github.com/NixOS/nixpkgs/commit/369650ef388e4a6488b1783dc747cab7559a90d4), to fix the `nix build .#pkgsStatic.poco` build. That earlier fix seems faulty - not sure it was ever correct.  Reverting that, I found that there was actually a dependency missing, and upstream seems to have [a bug with static builds](https://github.com/pocoproject/poco/issues/4871). [I have provided a workaround as a second pull request to you @trofi](https://github.com/trofi/nixpkgs/pull/3).
