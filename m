From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Fri, 15 Dec 2023 00:52:25 +0000
Message-ID: <274319.c1857098395@nixpkgs.nixlore.dev>
In-Reply-To: <274319@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#issuecomment-1857098395
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that `meta.platform` should list all of the platforms the package potentially could support, and that we prefer it to be static. It is also sufficient to set `badPlatforms` to affect `meta.unsupported`:

```
nix-repl> (runCommand "" { meta.badPlatforms = [builtins.currentSystem]; } "").meta.unsupported
true
```

I don't think we need to specify `badPlatforms` for source-provisioned packages, given that their dependencies' `outPaths` do not throw (well, except for the broken/unsupported errors). I didn't validate this however
