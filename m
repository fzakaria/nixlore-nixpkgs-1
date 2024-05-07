From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Tue, 07 May 2024 22:55:54 +0000
Message-ID: <309911.rc1593187512@nixpkgs.nixlore.dev>
In-Reply-To: <309911.patch.550c25c5798e@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev> <309911.patch.550c25c5798e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#discussion_r1593187512
X-GitHub-Login: arianvp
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

Should we do this on `"switch"` too?
