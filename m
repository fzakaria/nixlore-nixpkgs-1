From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Sun, 03 Mar 2024 18:41:35 +0000
Message-ID: <284135.rc1510348593@nixpkgs.nixlore.dev>
In-Reply-To: <284135.rc1510308864@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev> <284135.rc1510308864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#discussion_r1510348593
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/boot-counting.md b/nixos/modules/system/boot/loader/systemd-boot/boot-counting.md
> @@ -0,0 +1,37 @@
> +# Automatic boot assessment with systemd-boot {#sec-automatic-boot-assessment}
> +
> +## Overview {#sec-automatic-boot-assessment-overview}
> +
> +Automatic boot assessment (or boot-counting) is a feature of `systemd-boot` that allows for automatically detecting invalid boot entries.
> +When the feature is active, each boot entry has an associated counter with a user defined number of trials. Whenever `system-boot` boots an entry, its counter is decreased by one, ultimately being marked as *bad* if the counter ever reaches zero. However, if an entry is successfully booted, systemd will permanently mark it as *good* and remove the counter altogether. Whenever an entry is marked as *bad*, it is sorted last in the `systemd-boot` menu.

Thanks
