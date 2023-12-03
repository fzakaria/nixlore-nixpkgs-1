From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-10-23 -> unstable-2023-11-27; harec: unstable-2023-10-22 -> unstable-2023-11-29
Date: Sun, 03 Dec 2023 18:36:35 +0000
Message-ID: <271476.rc1413178805@nixpkgs.nixlore.dev>
In-Reply-To: <271476.patch.a47d6e0fd6ed@nixpkgs.nixlore.dev>
References: <271476@nixpkgs.nixlore.dev> <271476.patch.a47d6e0fd6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271476#discussion_r1413178805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  # is kept to avoid breakage.
> +  qbe = harec.qbeUnstable;
> +  # Until #265124 is merged (it's already on staging), this override is needed.
> +  tzdata' = tzdata.overrideAttrs (old: {
> +    postInstall = old.postInstall + ''
> +      cp leap-seconds.list $out/share/zoneinfo
> +    '';
> +  });

```suggestion
```
lets wait until staging-next is merged https://nixpk.gs/pr-tracker.html?pr=265124
