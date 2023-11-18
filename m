From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 03:59:22 +0000
Message-ID: <265783.rc1398063057@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398063057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +      type = types.str;
> +      description = lib.mdDoc "Folder to store the config file.";
> +      default = "/etc/bitwarden/bwdc";
> +    };
> +    interval = mkOption {
> +      type = types.str;
> +      default = "*:0,15,30,45";
> +      description = lib.mdDoc "When to run the connector, OnCalendar syntax.";

```suggestion
      description = lib.mdDoc "The interval when to run the connector. This uses systemd's OnCalendar syntax.";
```
