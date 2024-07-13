From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: abbility to add downstream exporters
Date: Sat, 13 Jul 2024 13:27:07 +0000
Message-ID: <298171.rc1676825497@nixpkgs.nixlore.dev>
In-Reply-To: <298171.rc1676824527@nixpkgs.nixlore.dev>
References: <298171@nixpkgs.nixlore.dev> <298171.rc1676824527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298171#discussion_r1676825497
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.md b/nixos/modules/services/monitoring/prometheus/exporters.md
> @@ -183,3 +183,20 @@ in
> [...]
> +Then create a module that imports the exporter
> +
> +```nix
> +{ modulesPath, ... }: {
> +  imports = [
> +    (import "${modulesPath}/services/monitoring/prometheus/mk-downstream-exporter.nix" {
> +      name = "EXPORTER";
> +      file = ./EXPORTER-exporter.nix;

Current exporters are also files, this fits the pattern.

I could extend it to take a function too and call the option "module" therefore keeping it similar to how "imports" works right now
