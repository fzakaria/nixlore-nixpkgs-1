From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_mpvScripts.uosc:_4.7.0_=E2=86=92_5.1.1?=
Date: Wed, 29 Nov 2023 15:51:59 +0000
Message-ID: <270962.rc1409497216@nixpkgs.nixlore.dev>
In-Reply-To: <270962.patch.ce2dcc6dcb6b@nixpkgs.nixlore.dev>
References: <270962@nixpkgs.nixlore.dev> <270962.patch.ce2dcc6dcb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270962#discussion_r1409497216
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
> @@ -5,31 +5,29 @@ let
> [...]
> +    let super = args self;
> +    in lib.recursiveUpdate (orig super) super
> +  ;
>  in
> -lib.makeOverridable (
> +
> +lib.makeOverridable (args: stdenvNoCC.mkDerivation (extendedBy
> +  (if lib.isFunction args then args else (_: args)) (

I guess this could be made into a reusable function in `lib`, something like
```nix
withDefaults mkDerivation (self: args: { ... })
```

I think that should be something for a later PR, though.
