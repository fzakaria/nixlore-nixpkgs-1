From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Fri, 14 Jun 2024 11:44:56 +0000
Message-ID: <319535.rc1639701957@nixpkgs.nixlore.dev>
In-Reply-To: <319535.rc1638951618@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev> <319535.rc1638951618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1639701957
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -18,6 +18,8 @@
>  
>  ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
>  
> +- `gnome.nautilus` was renamed to `nautilus` and is now expected to be managed through [](#opt-programs.nautilus.enable) NixOS option. Additionally, binary Nautilus extensions will no longer be picked up from [](#opt-environment.systemPackages), they need to be installed through [](#opt-programs.nautilus.extensions). (This does not apply to `nautilus-python` scripts, which should be installed through as before.)

> Each package will be in a different store path so we cannot put them all into the variable that expects a single path.

Yes but what still, in the module level, you can symlinkJoin the extensions to a single path and use that as the value for `$NAUTILUS_4_EXTENSION_DIR`.
