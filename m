From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Tue, 04 Feb 2025 17:22:26 +0000
Message-ID: <376988.c2634608501@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2634608501
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for clarifying!

> > We should consider reverting this again, so that we can find a reliable solution.
> 
> We have at least 3 downstream projects breaking on this and I have a feeling that some might wait to see what happens here: If this gets reverted, they won't need to fix it on their side.

I don't have an opinion on whether this should be reverted or iterated on, but it does feel like there's a few details that could be improved. E.g. the `nixpkgs.xxPlatform` options no longer being coerced to attrs via an `apply` function and the broken equality check for `buildPlatform == hostPlatform`.

In nixvim we had to bisect in order to find this PR; we had this error:
```
error: assertion '(((builtins).isAttrs localSystem) -> (! ((localSystem) ? parsed)))' failed
       at /nix/store/2cxciy0vg27dg357nm08gvgmr00j1f90-source/pkgs/top-level/default.nix:51:1
```

If this isn't reverted, perhaps the assertions could use `lib.assertMsg` to better explain what the issue is and how users should avoid it?
