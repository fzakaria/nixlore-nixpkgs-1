From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Thu, 03 Apr 2025 09:49:32 +0000
Message-ID: <355716.rc2026621050@nixpkgs.nixlore.dev>
In-Reply-To: <355716.rc2023842989@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.rc2023842989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2026621050
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,260 @@
> [...]
> +          Group = if cfg.group == null then "alist" else cfg.group;
> +          Restart = "on-failure";
> +          RestartSec = "10s";
> +          StateDirectory = "alist";
> +          RuntimeDirectory = "alist";
> +          WorkingDirectory = cfg.stateDir;
> +          LoadCredential =
> +            lib.optional (cfg.settings.scheme.cert_file != null) "tls-cert:${cfg.settings.scheme.cert_file}"

Fixed by setting a default value for each.

```nix
     settings.scheme.cert_file = lib.mkDefault null;
     settings.scheme.key_file = lib.mkDefault null;
```
