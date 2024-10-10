From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gerrit: Apply initial hardening using the systemd unit
Date: Thu, 10 Oct 2024 08:09:31 +0000
Message-ID: <347661.rc1794930423@nixpkgs.nixlore.dev>
In-Reply-To: <347661.patch.3d30811d4ede@nixpkgs.nixlore.dev>
References: <347661@nixpkgs.nixlore.dev> <347661.patch.3d30811d4ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347661#discussion_r1794930423
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
> @@ -222,6 +222,27 @@ in
> [...]
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectProc = "noaccess";
> +        ProtectSystem = "full";
> +        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;

Does gerrit support sending mail via a `sendmail` executable, or only via an stmp server? I think this would break `sendmail` integration.
