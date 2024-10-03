From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 01:06:21 +0000
Message-ID: <345940.rc1785501415@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.98cb289a8361@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.98cb289a8361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1785501415
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
> @@ -0,0 +1,207 @@
> [...]
> +    host = lib.mkOption {
> +      type = types.str;
> +      default = "localhost";
> +      description = "The host that authentik will listen on.";
> +    };
> +    port = mkOption {
> +      type = types.port;
> +      default = 9000;

authentik listens on http and https by default. having only `port` here might be insufficient
