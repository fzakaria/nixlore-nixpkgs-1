From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Nixpkgs entrypoint lib, `<flake>.lib.nixpkgs.configure`, `(import <nixpkgs>).configure`
Date: Sun, 27 Apr 2025 15:40:18 +0000
Message-ID: <402298.rc2062661969@nixpkgs.nixlore.dev>
In-Reply-To: <402298.patch.3930c9f69e78@nixpkgs.nixlore.dev>
References: <402298@nixpkgs.nixlore.dev> <402298.patch.3930c9f69e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402298#discussion_r2062661969
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/abs/default.nix b/pkgs/abs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      # From what I understand, elaboration isn't necessarily idempotent or good.
> +      # For now we'll just do the minimum.
> +      elaborateSomewhat = platform: if isString platform then { system = platform; } else platform;
> +
> +      hostPlatform = elaborateSomewhat parameters.hostPlatform;
> +      buildPlatform = elaborateSomewhat parameters.buildPlatform;
> +
> +      isCross = parameters?buildPlatform && ! lib.systems.equals hostPlatform buildPlatform;

To properly call `equals`, we'd need fully elaborated systems, I think. That's because there could be redundant data passed to one system, that will elaborate to the same platform, but is not exactly the same attrset.

For example:

```
{ system = "x86_64-linux"; }
{ config = "x86_64-unknown-linux-gnu"; }
```

Those two should be equal, but `equals` as-is would return false.

---

However, do we even need to do all the `isCross` logic? The old interface needed it, because `system` would default to set `localSystem`. This defaults to set `hostPlatform`, though.

Could we reduce `isCross` to `isCross = parameters ? buildPlatform`? I'm not sure what the implications for the NixOS nixpkgs modules would be, though.

Note, that `top-level/default.nix` does "equals dance" as well (but with elaborated systems), so this might not make any practical difference, if we leave it out here.
