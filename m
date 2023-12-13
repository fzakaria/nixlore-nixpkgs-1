From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: wait for start notification to prevent startup race
Date: Wed, 13 Dec 2023 03:24:25 +0000
Message-ID: <273878.rc1424805121@nixpkgs.nixlore.dev>
In-Reply-To: <273878.rc1424803522@nixpkgs.nixlore.dev>
References: <273878@nixpkgs.nixlore.dev> <273878.rc1424803522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273878#discussion_r1424805121
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -196,7 +196,8 @@ in
>              before = [ "sshd.service" ];
>              wantedBy = [ "multi-user.target" ];
>              serviceConfig = {
> -              Type = "simple";
> +              Type = "notify";
> +              NotifyAccess = "main";

Sounds good. Did it because of the Nebula example code but am happy to remove it.
