From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Sun, 22 Oct 2023 12:19:56 +0000
Message-ID: <262731.rc1367895572@nixpkgs.nixlore.dev>
In-Reply-To: <262731.patch.cae154a67eb8@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev> <262731.patch.cae154a67eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#discussion_r1367895572
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -20,6 +20,59 @@ in
>        '';
>      };
>  
> +    systemd.tmpfiles.settings = mkOption {
> +      description = ''

`description` values should follow proper sentence structure and grammar

additionally... if we're going to the effort of making a really nice wrapper like this (❤️ @Lassulus) we should really make a good description that explains why NixOS has a special relationship with `tmpfiles` - our love of declarative approach over `bash` scripts - and specifically emphasize that `tmpfiles` is a misleading name

i mention this because the name really throws off new people! outside of NixOS this feature of `systemd` is not as popular and well known so we should really clarify the situation... then people can say "that nixos distro has really good docs!" 😄
