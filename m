From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 17:17:53 +0000
Message-ID: <267983.rc1409629538@nixpkgs.nixlore.dev>
In-Reply-To: <267983.patch.8d3cf213db5a@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.patch.8d3cf213db5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409629538
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -757,7 +752,7 @@ in {
>          ++ mapAttrsToList mkSourceAssertions jobs
>          ++ mapAttrsToList mkRemovableDeviceAssertions jobs;
>  
> -      system.activationScripts = mapAttrs' mkActivationScript jobs;
> +      systemd.tmpfiles.settings = mapAttrs' mkTmpfiles jobs;

Love this transformation.
