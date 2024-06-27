From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: fix building without systemd
Date: Thu, 27 Jun 2024 12:07:10 +0000
Message-ID: <322836.rc1657020138@nixpkgs.nixlore.dev>
In-Reply-To: <322836.rc1657013966@nixpkgs.nixlore.dev>
References: <322836@nixpkgs.nixlore.dev> <322836.rc1657013966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322836#discussion_r1657020138
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/without-systemd.patch b/pkgs/tools/networking/networkmanager/without-systemd.patch
> @@ -0,0 +1,67 @@
> [...]
> +index e664a4a720..7ba502086f 100644
> +--- a/src/libnm-systemd-core/src/libsystemd-network/sd-dhcp-duid.c
> ++++ b/src/libnm-systemd-core/src/libsystemd-network/sd-dhcp-duid.c
> +@@ -193,6 +193,7 @@ int sd_dhcp_duid_set_en(sd_dhcp_duid *duid) {
> +         return 0;
> + }
> +
> ++#if 0

Did you read the commit message of the patch?  This whole file is vendored from libsystemd, but these functions aren't used by NetworkManager at all, as is standard practice for NetworkManager.  If you look at the upstream MR, they're planning on merging this change exactly as-is once some comments are added.
