From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scion: init
Date: Sun, 24 Mar 2024 22:39:00 +0000
Message-ID: <298737.rc1536927181@nixpkgs.nixlore.dev>
In-Reply-To: <298737.patch.99e488e2df09@nixpkgs.nixlore.dev>
References: <298737@nixpkgs.nixlore.dev> <298737.patch.99e488e2df09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298737#discussion_r1536927181
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/scion/scion-dispatcher.nix b/nixos/modules/services/networking/scion/scion-dispatcher.nix
> @@ -0,0 +1,73 @@
> [...]
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        Group = "scion";
> +        DynamicUser = true;
> +        BindPaths = [ "/dev/shm:/run/shm" ];

Nice job getting the dispatcher working and figure out this requirement for `/dev/shm`
