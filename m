From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: create initramfs /lib at build time
Date: Mon, 06 Nov 2023 13:29:15 +0000
Message-ID: <264310.rc1383333860@nixpkgs.nixlore.dev>
In-Reply-To: <264310.rc1382720891@nixpkgs.nixlore.dev>
References: <264310@nixpkgs.nixlore.dev> <264310.rc1382720891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264310#discussion_r1383333860
X-GitHub-Login: NickCao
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

> No, I mean, this path only exists in stage 1, and I don't see anything else in the stage 1 script that touches lib, so what other things that can be in lib are you talking about?

I'm not aware of anything currently, but we can always avoid a later footgun.
