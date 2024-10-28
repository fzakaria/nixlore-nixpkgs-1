From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: Clear cache directory before start
Date: Mon, 28 Oct 2024 22:42:14 +0000
Message-ID: <337520.rc1819862465@nixpkgs.nixlore.dev>
In-Reply-To: <337520.rc1819857286@nixpkgs.nixlore.dev>
References: <337520@nixpkgs.nixlore.dev> <337520.rc1819857286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337520#discussion_r1819862465
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -412,6 +412,7 @@ in
>          intel-gpu-tools
>        ];
>        serviceConfig = {
> +        ExecStartPre = "-rm /var/cache/frigate/*.mp4";

This was intentional.

If you use `ExecStartPre=-` instead of `ExecStartPre=`, the pre command is not required for the actual service. And because e.g. on the first start of frigate the folder is empty, or if we restart it without any cameras in record mode, we need to address the fact that the folder could be empty and there are no files to delete.

With your change, Frigate wouldn't start in many setups.
