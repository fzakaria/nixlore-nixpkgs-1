From: "dkowis" <dkowis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/vmagent: 24.11 vmagent is json when it needs to be yaml
Date: Sun, 30 Mar 2025 21:52:52 +0000
Message-ID: <394736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394736
X-GitHub-Login: dkowis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The vmagent configuration is [configured to be the "json" type](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/services/monitoring/vmagent.nix#L10), which does not work with vmagent. It needs to be yaml. It is yaml in [master](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/vmagent.nix#L10), but it's broken in 24.11 and if I use the unstable package. The module is correct in unstable, it specifies 'yaml' not 'json' in the search, but I'm uncertain how to use that properly without unstabling everything.

Could it be backported into stable, or can I understand how to use "unstable" only for this module, not the rest of the modules?

### Steps to reproduce

Configure a vmagent, and try to give it some config: It won't start.

```nix      
services.vmagent = {
        enable = true;
        package = pkgs.unstable.vmagent; #will this solve it?
        remoteWrite.url = "http://localhost:8428/api/v1/write"; #we're writing locally here
        prometheusConfig = {
          scrape_config_files = [
            "/run/credentials/vmagent.service/homeassistant.yaml"
            "/run/credentials/vmagent.service/control_dnsdist.yaml"
          ];
          scrape_configs = [
            {
              job_name = "vmalert";
              static_configs = [
                {
                  targets = ["127.0.0.1:8880"];
                }
              ];
            }
];
};
```

Or see my nixos-configuration here: https://forge.light.kow.is/kowis-projects/nixos-configuration/src/branch/main/hosts/common/modules-ng/monitoring-server/victoriametrics.nix#L90

### Expected behaviour

vmagent should have a yaml configuration file that actually works

### Screenshots

_No response_

### Relevant log output

```console
Mar 30 16:46:59 monitor systemd[1]: Starting vmagent system service...
Mar 30 16:46:59 monitor systemd[1]: Started vmagent system service.
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.764Z        info        VictoriaMetrics/lib/logger/flag.go:12        build version: 1.112.0
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.765Z        info        VictoriaMetrics/lib/logger/flag.go:13        command-line flags
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.765Z        info        VictoriaMetrics/lib/logger/flag.go:20          -promscrape.config="/nix/store/vgwd8m33ighawnkjvnxqsq848x4flk26-prometheusConfig.yaml"
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.765Z        info        VictoriaMetrics/lib/logger/flag.go:20          -remoteWrite.tmpDataPath="/var/cache/vmagent/remote_write_tmp"
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.765Z        info        VictoriaMetrics/lib/logger/flag.go:20          -remoteWrite.url="secret"
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.765Z        info        VictoriaMetrics/app/vmagent/main.go:144        starting vmagent at "[:8429]"...
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.766Z        info        VictoriaMetrics/lib/memory/memory.go:42        limiting caches to 3707756544 bytes, leaving 2471837696 bytes to the OS according to -memory.allowedPercent=60
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.766Z        info        VictoriaMetrics/lib/persistentqueue/fastqueue.go:71        opened fast queue at "/var/cache/vmagent/remote_write_tmp/persistent-queue/1_FF9C8EEDCB08798A" with maxInmemoryBlocks=1600, it contains 0 pending bytes, persistence is enabled
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.768Z        info        VictoriaMetrics/app/vmagent/remotewrite/client.go:211        initialized client for -remoteWrite.url="1:secret-url"
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.768Z        info        VictoriaMetrics/lib/promscrape/scraper.go:118        reading scrape configs from "/nix/store/vgwd8m33ighawnkjvnxqsq848x4flk26-prometheusConfig.yaml"
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.768Z        info        VictoriaMetrics/app/vmagent/main.go:169        started vmagent in 0.003 seconds
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.768Z        info        VictoriaMetrics/lib/httpserver/httpserver.go:169        started server at http://0.0.0.0:8429/
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.769Z        info        VictoriaMetrics/lib/httpserver/httpserver.go:171        pprof handlers are exposed at http://0.0.0.0:8429/debug/pprof/
Mar 30 16:46:59 monitor vmagent[39962]: 2025-03-30T21:46:59.769Z        fatal        VictoriaMetrics/lib/promscrape/scraper.go:121        cannot read "/nix/store/vgwd8m33ighawnkjvnxqsq848x4flk26-prometheusConfig.yaml": cannot parse Prometheus config from "/nix/store/vgwd8m33ighawnkjvnxqsq848x4flk26-prometheusConfig.yaml": cannot unmarshal data from `scrape_config_files` /run/credentials/vmagent.service/homeassistan>
Mar 30 16:46:59 monitor vmagent[39962]:   line 1: cannot unmarshal !!map into []*promscrape.ScrapeConfig; pass -promscrape.config.strictParse=false command-line flag for ignoring invalid scrape_config_files
Mar 30 16:46:59 monitor systemd[1]: vmagent.service: Main process exited, code=exited, status=255/EXCEPTION
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.84, NixOS, 24.11 (Vicuna), 24.11.20250329.c570c1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/hc0s89bfk3j52scsq7vs7j7bx73ppp6b-source`

### Notify maintainers

@yorickvP @ivan @leona-ya @Shawn8901 @ryan4yin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394736
