From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid Two Sets of systemd Binaries in System Closure
Date: Wed, 18 Oct 2023 17:56:45 +0000
Message-ID: <261798.rc1364305992@nixpkgs.nixlore.dev>
In-Reply-To: <261798.patch.79f60450063e@nixpkgs.nixlore.dev>
References: <261798@nixpkgs.nixlore.dev> <261798.patch.79f60450063e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261798#discussion_r1364305992
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -134,6 +134,8 @@
>  , withUtmp ? !stdenv.hostPlatform.isMusl
>    # tests assume too much system access for them to be feasible for us right now
>  , withTests ? false
> +  # build only libudev and libsystemd
> +, onlyLibs ? false

A bit of nitpicking: what about

```suggestion
, buildLibsOnly ? false
```

Nix lang allows more descriptive attributes.
