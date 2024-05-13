From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wazuh-agent: init at 4.7.3
Date: Mon, 13 May 2024 08:07:22 +0000
Message-ID: <309573.rc1598047087@nixpkgs.nixlore.dev>
In-Reply-To: <309573.patch.cc90d5e2ef03@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev> <309573.patch.cc90d5e2ef03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573#discussion_r1598047087
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/wazuh/wazuh.nix b/nixos/modules/services/security/wazuh/wazuh.nix
> @@ -0,0 +1,121 @@
> [...]
> +    services.wazuh = {
> +      agent = {
> +        enable = mkEnableOption "Wazuh agent";
> +
> +        managerIP = mkOption {
> +          type = types.str;
> +          description = ''
> +            The IP address or hostname of the manager. This is a required value.

Not necessary — if there's no default given, it's required.
```suggestion
            The IP address or hostname of the manager.
```
