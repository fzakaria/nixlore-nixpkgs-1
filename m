From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prometheus.exporters.node - not able to overwrite package
Date: Tue, 18 Mar 2025 08:38:56 +0000
Message-ID: <390891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390891
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
first sorry that I use a blank template but this isn't a bug or a request for a new module. It's a request for a new option in a module.

When I set up a new prometheus server like that:
``` nix
services.prometheus = {
  enable = true;
  package = unstable.prometheus;
  scrapeConfigs = [
  {
    job_name = "hostname";
    static_configs = [{
      targets = [ "localhost:${toString config.services.prometheus.exporters.node.port}" ];
    }];
  }
  ];
};
```
I'm able to overwrite the used package (here I'm using the latest version from untable). However, this option isn't working for the node exporter:
``` nix
services.prometheus.exporters.node = {
  enable = true;
  package = unstable.prometheus-node-exporter;
  enabledCollectors = [ "systemd" ];
};
```
This produces:
```log
[root@host:~]# nixos-rebuild switch --upgrade
unpacking 2 channels...
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35741:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:33591:
       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `assertions':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/monitoring/prometheus/exporters.nix':

       … while evaluating the option `services.prometheus.exporters.node':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `services.prometheus.exporters.node.package' does not exist. Definition values:
       - In `/etc/nixos/configuration.nix': <derivation node_exporter-1.9.0>
```
A third party website mentioned that option: https://mynixos.com/nix-darwin/option/services.prometheus.exporters.node.package (note: it seems that this is for darwin, I use x86).

My used version is 24.11 (and unstable for prometheus and node exporter).

I'm pinging you @WilliButz  because I've found you as maintainer at the [exporters.nix](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/services/monitoring/prometheus/exporters.nix) file.

If i made issues creating this issue I'm very sorry. Pls contact me if you need more information or something like that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390891
