From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pgbouncer: add services.pgbouncer.settings option
Date: Tue, 14 May 2024 12:48:55 +0000
Message-ID: <308700.rc1599972565@nixpkgs.nixlore.dev>
In-Reply-To: <308700.patch.bfb9d1825d54@nixpkgs.nixlore.dev>
References: <308700@nixpkgs.nixlore.dev> <308700.patch.bfb9d1825d54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308700#discussion_r1599972565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgbouncer.nix b/nixos/modules/services/databases/pgbouncer.nix
> @@ -1,543 +1,58 @@
> [...]
> -in {
> +  settingsFormat = pkgs.formats.ini { };
> +  configFile = settingsFormat.generate "pgbouncer.ini" cfg.settings;
> +  configPath = "pgbouncer/pgbouncer.ini";
> +in
> +{
> +  imports = [
> +    (lib.mkRemovedOptionModule [ "services" "pgbouncer" "logFile" ] "Use services.pgbouncer.settings instead.")

Would it be feasible to use mkRenamedOption instead?
