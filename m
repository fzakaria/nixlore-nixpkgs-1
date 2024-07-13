From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: abbility to add downstream exporters
Date: Sat, 13 Jul 2024 13:18:21 +0000
Message-ID: <298171.rc1676824527@nixpkgs.nixlore.dev>
In-Reply-To: <298171.patch.67d346966d93@nixpkgs.nixlore.dev>
References: <298171@nixpkgs.nixlore.dev> <298171.patch.67d346966d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298171#discussion_r1676824527
X-GitHub-Login: nicoonoclaste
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

Why does this need to be passed via a file?  Being able to pass that inline seems useful, at least for exporters with little-to-no configurability; it seems better from a readability standpoint, than having to jump files (and mental contexts) to get potentially-little information.
