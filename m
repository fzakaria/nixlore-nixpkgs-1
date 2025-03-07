From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: Move package definition into by-name structure
Date: Fri, 07 Mar 2025 12:51:19 +0000
Message-ID: <378121.c2706383661@nixpkgs.nixlore.dev>
In-Reply-To: <378121@nixpkgs.nixlore.dev>
References: <378121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378121#issuecomment-2706383661
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at other packages, it seems one cannot access attributes on the expression returned from callPackage. What they seem to do is either hand in an argument that decides what to build, or define different nix files as entry points. So something like that:

```
by-name/mumble/
  - package.nix: all the code
  - murmur.nix: (callPackage ./package.nix).murmur
  - mumble_overlay.nix: (callPackage ./package.nix).mumble_overlay
  - mumble: (callPackage ./package.nix).mumble
```

Not sure how much I like it, but that could at least be a start for experiments.
