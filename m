From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 21:39:28 +0000
Message-ID: <399627.rc2051155419@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.6c7756d92437@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.6c7756d92437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2051155419
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -0,0 +1,87 @@
> [...]
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@privileged"
> +          "~@resources"
> +        ];
> +        LoadCredential = [ "livekit-secrets:${cfg.keyFile}" ];
> +        ExecStart = lib.getExe cfg.package;

The ordering of these seems weird. They're better kept at the top, because they're the plumbing, while the rest is hardening.
