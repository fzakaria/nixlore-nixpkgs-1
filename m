From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: init at 0.9.0, add module
Date: Tue, 05 Nov 2024 17:57:32 +0000
Message-ID: <350730.rc1829790022@nixpkgs.nixlore.dev>
In-Reply-To: <350730.patch.1cf796812aaa@nixpkgs.nixlore.dev>
References: <350730@nixpkgs.nixlore.dev> <350730.patch.1cf796812aaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350730#discussion_r1829790022
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/whoogle-search.nix b/nixos/modules/services/networking/whoogle-search.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +      environment = {
> +        CONFIG_VOLUME = "/var/lib/whoogle-search";
> +      } // cfg.extraEnv;
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${pkgs.whoogle-search}/bin/whoogle-search"

```suggestion
        ExecStart = "${lib.getExe pkgs.whoogle-search}"
```
