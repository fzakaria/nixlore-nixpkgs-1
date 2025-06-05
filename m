From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikiman: package sources
Date: Thu, 05 Jun 2025 22:39:01 +0000
Message-ID: <414346.rc2130732246@nixpkgs.nixlore.dev>
In-Reply-To: <414346.patch.aa9a75dda6cb@nixpkgs.nixlore.dev>
References: <414346@nixpkgs.nixlore.dev> <414346.patch.aa9a75dda6cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414346#discussion_r2130732246
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wikiman/package.nix b/pkgs/by-name/wi/wikiman/package.nix
> @@ -55,7 +65,35 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +          inherit (finalAttrs) version;
> +
> +          src = fetchzip {
> +            inherit (v) url hash;
> +          };
> +
> +          dontConfigure = true;
> +          dontBuild = true;

Getting a bit nitpick-y here, but the `fixupPhase` doesn't do much (except error for tldr, found a fix below), so I guess we can keep the sources as-is.

Edit: at least for `devdocs`, the biggest one, `diffoscope` reports that both the output with and without fixup are exactly the same...

```suggestion
          dontConfigure = true;
          dontBuild = true;
          dontFixup = true;
```
