From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Thu, 13 Jun 2024 21:08:16 +0000
Message-ID: <319535.rc1638951618@nixpkgs.nixlore.dev>
In-Reply-To: <319535@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1638951618
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -18,6 +18,8 @@
>  
>  ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
>  
> +- `gnome.nautilus` was renamed to `nautilus` and is now expected to be managed through [](#opt-programs.nautilus.enable) NixOS option. Additionally, binary Nautilus extensions will no longer be picked up from [](#opt-environment.systemPackages), they need to be installed through [](#opt-programs.nautilus.extensions). (This does not apply to `nautilus-python` scripts, which should be installed through as before.)

Need to decide what to do about packages `file-roller` like or `gnome-terminal`. People might be no be aware that the Nautilus features come from those packages and be confused when they disappear.

Though those two have NixOS modules so perhaps we could set `programs.nautilus.extensions` unconditionally. It feels a bit iffy but that is the nature of one package extending another. It also would not be possible to disable just the Nautilus extension but that is not different from status quo.
