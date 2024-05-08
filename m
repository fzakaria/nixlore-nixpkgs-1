From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Wed, 08 May 2024 18:20:51 +0000
Message-ID: <309911.rc1594459228@nixpkgs.nixlore.dev>
In-Reply-To: <309911.rc1593187512@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev> <309911.rc1593187512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#discussion_r1594459228
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -110,6 +110,8 @@
>  }
>  
>  if ($action eq "boot") {
> +    # /run/next-system/activate is called when systemctl soft-reboot is called
> +    system("@coreutils@/bin/ln", "-sfn", "$toplevel", "/run/next-system") == 0 or exit 1;

Doesn't seem necessary. The point of `next-system` is to have a link to activate on soft-reboot, and a `switch` will have already activated the new system. Even on a `soft-reboot`, reactivation shouldn't be necessary.
