From: "ShadowApex" <ShadowApex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Wed, 25 Dec 2024 18:11:10 +0000
Message-ID: <368017.rc1897441992@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1897054122@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1897054122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1897441992
X-GitHub-Login: ShadowApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  dontStrip = withDebug;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export GODOT="${godot_4}/bin/godot4"
> +    export GODOT_VERSION=$($GODOT --version | grep -o '[0-9].*[0-9]\.' | sed 's/\.$//')
> +    export GODOT_RELEASE=$($GODOT --version | grep -oP '^[0-9].*?[a-z]\.' | grep -oP '[a-z]+')

That's true, I'll update this to pull the version and release from `godot_4.version`:

```bash
    GODOT_VERSION=$(echo "${godot_4.version}" | cut -d'-' -f1)
    GODOT_RELEASE=$(echo "${godot_4.version}" | cut -d'-' -f2)
```
