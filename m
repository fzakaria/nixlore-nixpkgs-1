From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etcd: fixes etcd failing to start at boot and add openFirewall option
Date: Sat, 13 Jan 2024 22:48:43 +0000
Message-ID: <279268.rc1451617004@nixpkgs.nixlore.dev>
In-Reply-To: <279268.patch.cbe8e0c9809a@nixpkgs.nixlore.dev>
References: <279268@nixpkgs.nixlore.dev> <279268.patch.cbe8e0c9809a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279268#discussion_r1451617004
X-GitHub-Login: bryanasdev000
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

I think that for firewall.service needs an if, not everybody may be running it.

Also, I think a note on changelog/release notes for the next version is good (if you need a reference https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/8/html/configuring_and_managing_networking/systemd-network-targets-and-services_configuring-and-managing-networking), not sure how this change impacts the use of etcd on nixpkgs (for example, Kubernetes).
