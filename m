From: "dkowis" <dkowis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vmagent: 24.11 vmagent is json when it needs to be yaml
Date: Tue, 01 Apr 2025 18:35:10 +0000
Message-ID: <394736.c2770359568@nixpkgs.nixlore.dev>
In-Reply-To: <394736@nixpkgs.nixlore.dev>
References: <394736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394736#issuecomment-2770359568
X-GitHub-Login: dkowis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I'm pretty sure I grabbed everything the logs gave me, but lemme get them again just to be sure.

```
Apr 01 04:41:34 monitor systemd[1]: vmagent.service: Failed with result 'exit-code'.
Apr 01 04:41:34 monitor systemd[1]: vmagent.service: Consumed 45ms CPU time, 5.6M memory peak, 384B incoming IP traffic, 565B outgoing IP traffic.
Apr 01 04:41:34 monitor systemd[1]: vmagent.service: Scheduled restart job, restart counter is at 4.
Apr 01 04:41:34 monitor systemd[1]: Starting vmagent system service...
Apr 01 04:41:34 monitor systemd[1]: Started vmagent system service.
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.915Z        info        VictoriaMetrics/lib/logger/flag.go:12        build version: 1.113.0
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.915Z        info        VictoriaMetrics/lib/logger/flag.go:13        command-line flags
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.915Z        info        VictoriaMetrics/lib/logger/flag.go:20          -promscrape.config="/nix/store/vgwd8m33ighawnkjvnxqsq848x4flk26-prometheusConfig.yaml"
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.915Z        info        VictoriaMetrics/lib/logger/flag.go:20          -remoteWrite.tmpDataPath="/var/cache/vmagent/remote_write_tmp"
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.915Z        info        VictoriaMetrics/lib/logger/flag.go:20          -remoteWrite.url="secret"
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.915Z        info        VictoriaMetrics/app/vmagent/main.go:144        starting vmagent at "[:8429]"...
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.916Z        info        VictoriaMetrics/lib/memory/memory.go:42        limiting caches to 3707756544 bytes, leaving 2471837696 bytes to the OS according to -memory.allowedPercent=60
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.917Z        info        VictoriaMetrics/lib/persistentqueue/fastqueue.go:71        opened fast queue at "/var/cache/vmagent/remote_write_tmp/persistent-queue/1_FF9C8EEDCB08798A" with maxInmemoryBlocks=1600, it contains 0 pending bytes, persistence is enabled
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.920Z        info        VictoriaMetrics/app/vmagent/remotewrite/client.go:211        initialized client for -remoteWrite.url="1:secret-url"
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.920Z        info        VictoriaMetrics/app/vmagent/main.go:169        started vmagent in 0.005 seconds
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.921Z        info        VictoriaMetrics/lib/promscrape/scraper.go:118        reading scrape configs from "/nix/store/vgwd8m33ighawnkjvnxqsq848x4flk26-prometheusConfig.yaml"
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.922Z        info        VictoriaMetrics/lib/httpserver/httpserver.go:169        started server at http://0.0.0.0:8429/
Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.922Z        info        VictoriaMetrics/lib/httpserver/httpserver.go:171        pprof handlers are exposed at http://0.0.0.0:8429/debug/pprof/

### FOUND IT \/

Apr 01 04:41:34 monitor vmagent[7697]: 2025-04-01T09:41:34.922Z        fatal        VictoriaMetrics/lib/promscrape/scraper.go:121        cannot read "/nix/store/vgwd8m33ighawnkjvnxqsq848x4flk26-prometheusConfig.yaml": cannot parse Prometheus config from "/nix/store/vgwd8m33ighawnkjvnxqsq848x4flk26-prometheusConfig.yaml": cannot unmarshal data from `scrape_config_files` /run/credentials/vmagent.service/homeassistant.yaml: yaml: unmarshal errors:
Apr 01 04:41:34 monitor vmagent[7697]:   line 1: cannot unmarshal !!map into []*promscrape.ScrapeConfig; pass -promscrape.config.strictParse=false command-line flag for ignoring invalid scrape_config_files


Apr 01 04:41:34 monitor systemd[1]: vmagent.service: Main process exited, code=exited, status=255/EXCEPTION
Apr 01 04:41:34 monitor systemd[1]: vmagent.service: Failed with result 'exit-code'.
Apr 01 04:41:34 monitor systemd[1]: vmagent.service: Consumed 43ms CPU time, 5.9M memory peak, 384B incoming IP traffic, 565B outgoing IP traffic.
Apr 01 04:41:35 monitor systemd[1]: vmagent.service: Scheduled restart job, restart counter is at 5.
Apr 01 04:41:35 monitor systemd[1]: vmagent.service: Start request repeated too quickly.
Apr 01 04:41:35 monitor systemd[1]: vmagent.service: Failed with result 'exit-code'.
Apr 01 04:41:35 monitor systemd[1]: Failed to start vmagent system service.
```

You are correct in that it's in one of my other YAML files, not the JSON file, sorry, been staring at the thing for too long, and it was weird that the file is named .yaml and is json, and I didn't know that'd actually work since they have significantly different actual syntax.

It does look like the problem is me, and I'll come at it again with fresh eyes. 

Thanks for the help, and sorry for the noise!
