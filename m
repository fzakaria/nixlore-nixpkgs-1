From: "Rubikoid" <Rubikoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Tue, 23 Dec 2025 01:45:21 +0000
Message-ID: <332296.rc2641687032@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r2641687032
X-GitHub-Login: Rubikoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,266 @@
> [...]
> +          RestrictSUIDSGID = true;
> +          RestrictNamespaces = true;
> +          SystemCallArchitectures = "native";
> +          RestrictAddressFamilies = [
> +            "AF_INET"
> +            "AF_INET6"
> +          ];
> +          CapabilityBoundingSet = "";

There is a problem with these restrictions.

According to https://github.com/openthread/ot-br-posix/blob/main/src/web/web-service/ot_client.cpp#L94, otbr-web connects to daemon over AF_UNIX, to socket in `/run/openthread-wpan0.sock`
