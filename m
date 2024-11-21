From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 21 Nov 2024 07:11:33 +0000
Message-ID: <353651.rc1851477064@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1828347906@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1828347906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1851477064
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,165 @@
> [...]
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@privileged"
> +        ];
> +        StateDirectory = "conduwuit";

Okay then maybe the module should reflect that and automatically allocate a user/group and disable DynamicUser if `unix_socket_path != null`
