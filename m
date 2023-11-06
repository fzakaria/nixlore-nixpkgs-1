From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: create initramfs /lib at build time
Date: Mon, 06 Nov 2023 13:31:18 +0000
Message-ID: <264310.rc1383336336@nixpkgs.nixlore.dev>
In-Reply-To: <264310.rc1382720891@nixpkgs.nixlore.dev>
References: <264310@nixpkgs.nixlore.dev> <264310.rc1382720891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264310#discussion_r1383336336
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -349,6 +349,9 @@ let
>        [ { object = bootStage1;
>            symlink = "/init";
>          }
> +        { object = "${modulesClosure}/lib";
> +          symlink = "/lib";
> +        }

It would be a hard failure though — it's not going to quietly break some future thing.  If we find ourselves needing it (v. unlikely IMO especially since we're switching to systemd stage 1 at some point), it can be changed then.
