From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix systemd-ssh changes
Date: Mon, 17 Mar 2025 09:20:58 +0000
Message-ID: <390565.rc1998298208@nixpkgs.nixlore.dev>
In-Reply-To: <390565.rc1998257438@nixpkgs.nixlore.dev>
References: <390565@nixpkgs.nixlore.dev> <390565.rc1998257438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390565#discussion_r1998298208
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -618,7 +617,6 @@ in
>            restartTriggers = [ config.environment.etc."ssh/sshd_config".source ];
>  
>            serviceConfig = {
> -            Type = "notify";

@NyCodeGHG Yea, I'm pretty sure you're right that non-socket-activated `sshd.service` now supports `sd_notify`, which it didn't in the past. But I want to introduce that improvement in a separate PR where we can more seriously test and check it.
