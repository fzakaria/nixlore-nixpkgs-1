From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Sat, 06 Apr 2024 21:12:30 +0000
Message-ID: <285177.rc1554714983@nixpkgs.nixlore.dev>
In-Reply-To: <285177.patch.1816172445bb@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.patch.1816172445bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1554714983
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/krita.section.md b/doc/packages/krita.section.md
> @@ -0,0 +1,37 @@
> [...]
> +
> +If you want to add plugins instead of replacing, you can read the
> +list of previous plugins via `pkgs.krita.binaryPlugins`:
> +
> +```nix
> +(pkgs.krita.override {
> +    binaryPlugins = [ your-plugin ];
> +})

```suggestion
(pkgs.krita.override (old: {
    binaryPlugins = old.binaryPlugins ++ [ your-plugin ];
}))
```
