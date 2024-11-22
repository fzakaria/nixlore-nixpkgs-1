From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Fri, 22 Nov 2024 09:46:34 +0000
Message-ID: <320396.rc1853639162@nixpkgs.nixlore.dev>
In-Reply-To: <320396.patch.73307b55a1e5@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.patch.73307b55a1e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1853639162
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    mkdir -p $out/share/applications
> +    sed "s|PREFIX|$out|" linux/cwtch.template.desktop >$out/share/applications/cwtch.desktop
> +  '';
> +
> +  meta = {
> +    description = "A decentralized, privacy-preserving, multi-party messaging app";
> +    homepage = "https://cwtch.im/";
> +    changelog = "https://cwtch.im/changelog/";

Wrong/dead link, and it should point to the changelog of the *current* version. The upstream anchors make it a bit annoying to sync it with the package version so maybe there should be a comment that says that the changelog needs to be manually updated

```suggestion
    changelog = "https://docs.cwtch.im/changelog/#cwtch-115---october-1st-2024";
```
