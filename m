From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etcd: fixes etcd failing to start at boot and add openFirewall option
Date: Sun, 14 Jan 2024 00:28:50 +0000
Message-ID: <279268.rc1451631356@nixpkgs.nixlore.dev>
In-Reply-To: <279268.rc1451617004@nixpkgs.nixlore.dev>
References: <279268@nixpkgs.nixlore.dev> <279268.rc1451617004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279268#discussion_r1451631356
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etcd.nix b/nixos/modules/services/misc/etcd.nix
> @@ -159,7 +159,8 @@ in {
>      systemd.services.etcd = {
>        description = "etcd key-value store";
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "network.target" ];
> +      after = [ "firewall.service" "network-online.target" ];

The optional for the firewall makes sense, will update.
