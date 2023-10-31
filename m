From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.50.1 -> 1.52.0
Date: Tue, 31 Oct 2023 08:43:53 +0000
Message-ID: <264449.c1786756711@nixpkgs.nixlore.dev>
In-Reply-To: <264449@nixpkgs.nixlore.dev>
References: <264449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264449#issuecomment-1786756711
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh there is a dependency on Tailscale now.

I'm a bit surprise by your `nixpkgs-review` output @mfrw (I'm guessing timeout limit?), Tailscale seems to build just fine on my end.
It seems that the issue comes from `trayscale`, it seems to be blocked on this:
```
building '/nix/store/8k9cf1xyx6kydb4wyn87b5kbrvxqyif5-trayscale-0.10.4.drv'...
unpacking sources
unpacking source archive /nix/store/xzda5rvbdkjh97mmbgw05jhagi8wayzd-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
Building subPackage ./cmd/trayscale
```

However I do not think the issue is caused by Tailscale as it only depends on it at runtime with `gappsWrapperArgs`. Also I have the same issue when building it on `master` cc @K900 as the listed package maintainer.

I do not think this is a blocker for the Tailscale upgrade as the issue does not appear to be new/caused by this change.
