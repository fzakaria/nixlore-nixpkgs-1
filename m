From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: abbility to add downstream exporters
Date: Sat, 13 Jul 2024 15:57:26 +0000
Message-ID: <298171.rc1676849404@nixpkgs.nixlore.dev>
In-Reply-To: <298171.rc1676824527@nixpkgs.nixlore.dev>
References: <298171@nixpkgs.nixlore.dev> <298171.rc1676824527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298171#discussion_r1676849404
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

> Current exporters are also files, this fits the pattern.

I'm not saying it's necessarily wrong to put it in a separate file, especially in the current case: folder full of exporters, which the module automatically maps through `mkExporter`.  However, I think it would be pretty natural to either take in an already-resolved attrset, or a function (taking `pkgs`, `lib`, etc.)

Importing the file can be the responsibility of the caller then, which leaves them the ability to implement whatever conventions they use; for instance, if something ships a bunch of exporters which use a common configuration format (incl. cmdline parameters) the drv's author may want to automate the option and service definitions, which seems simpler to do if they can programatically generate that part before passing it to `mkExporter`.
(In principle it's entirely possible to do the same thing with pass-by-file, using IFD, but that gets kind of gnarly.)
