From: "sand4rt" <sand4rt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Fri, 13 Feb 2026 21:00:19 +0000
Message-ID: <424188.rc2806069742@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2806069742
X-GitHub-Login: sand4rt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    services.rustical.settings = {
> +      # We assume dataDir is used, so we require this value,
> +      # therefore no mkDefault
> +      data_store.sqlite.db_url = "${cfg.dataDir}/db.sqlite3";

```suggestion
      data_store.sqlite = {
         db_url = "${cfg.dataDir}/db.sqlite3";
         run_repairs = mkDefault true;
         skip_broken = mkDefault true;
      };
```

those are added recently: https://github.com/lennart-k/rustical/releases
