From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft: add systemd hardening helpers
Date: Tue, 13 Feb 2024 12:05:06 +0000
Message-ID: <288418.rc1487733573@nixpkgs.nixlore.dev>
In-Reply-To: <288418.patch.3011b7708b26@nixpkgs.nixlore.dev>
References: <288418@nixpkgs.nixlore.dev> <288418.patch.3011b7708b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288418#discussion_r1487733573
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-harden.nix b/nixos/modules/security/systemd-harden.nix
> @@ -0,0 +1,115 @@
> [...]
> +          RestrictSUIDSGID = mkDefault true;
> +
> +          ProtectHome = mkDefault true;
> +          ProtectClock = mkDefault true;
> +          ProtectControlGroups = mkDefault true;
> +
> +          RestrictAddressFamilies = mkDefault (
> +            ["AF_UNIX"] ++ lib.optional cfg.ipSockets ["AF_INET" "AF_INET6"]

This would result in a nested list. Please also note that we put spaces around braces and brackets in Nixpkgs.

```suggestion
            [ "AF_UNIX" ] ++ lib.optionals cfg.ipSockets [ "AF_INET" "AF_INET6" ]
```
