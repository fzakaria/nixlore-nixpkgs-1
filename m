From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Fri, 27 Dec 2024 06:21:27 +0000
Message-ID: <368017.rc1898292672@nixpkgs.nixlore.dev>
In-Reply-To: <368017.patch.8999ddeb1af4@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.patch.8999ddeb1af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1898292672
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    GODOT_VERSION=$(echo "${godot_4.version}" | cut -d'-' -f1)
> +    GODOT_RELEASE=$(echo "${godot_4.version}" | cut -d'-' -f2)
> +

Can be moved to env

```nix
  env = 
    let
      versionAndRelease = lib.splitString "-" godot_4.version;
    in
    {
      GODOT_VERSION = lib.elemAt versionAndRelease 0;
      GODOT_RELEASE = lib.elemAt versionAndRelease 1;
    };
```
