From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Thu, 05 Mar 2026 18:43:34 +0000
Message-ID: <315337.c4006962718@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-4006962718
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a made mind yet about to use `finalAttrs` over rec? Because I read some stuff about people are still not sure to A. use finalAttrs instead of rec and B. understanding there is `overrideAttrs` vs `override` on `finalAttrs`.

Looking at some recently merged pull requests, I'd say that the way to go is to use `finalAttrs` instead of `rec`. 

Here are some of the PRs I saw, all merged 2 weeks ago:
1. https://github.com/NixOS/nixpkgs/pull/489110
2. https://github.com/NixOS/nixpkgs/pull/493141
3. https://github.com/NixOS/nixpkgs/pull/491660

The 3rd pull request was opened specifically because Lix now emits a warning when dynamic attrs are used in rec attrsets, like so:

```nix
rec {
  # ...

  ${if stdenv.isDarwin then "hardeningDisable" else null} = [ "format" ];
}
```

I'm not sure how common this pattern is in nixpkgs...
