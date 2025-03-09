From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: Add option for group name
Date: Sun, 09 Mar 2025 09:22:58 +0000
Message-ID: <296832.rc1986262840@nixpkgs.nixlore.dev>
In-Reply-To: <296832.rc1986152508@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev> <296832.rc1986152508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832#discussion_r1986262840
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
> @@ -1,20 +1,25 @@
> [...]
> +  curl,
> +  libxml2,
> +  gd,
>  }:
> -
> +let
> +  inherit (nixos { }) config;
> +  group = config.programs.gphoto2.group or "camera";

> I don't have any more information than is in this thread: I think this doesn't work because I think nixos {} config returns static defaults instead of taking into account the users config.

OIC, would absolutely be good to test this. I might just write a smoke test for it, checking that the group is set correctly rather than anything actually functional.

> Btw, you can probably test/apply this PR onto whatever nixpkgs revision your NixOS system is built from -- it doesn't have to be master.

I'm afraid I don't know how to do that. The official [Nixpkgs/Reviewing changes](https://wiki.nixos.org/wiki/Nixpkgs/Reviewing_changes#Flakes) article doesn't seem to explain how to do that.
