From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.prometheus.exporters.restic requires write access but it is locked down
Date: Sat, 05 Oct 2024 20:47:14 +0000
Message-ID: <342243.c2395193422@nixpkgs.nixlore.dev>
In-Reply-To: <342243@nixpkgs.nixlore.dev>
References: <342243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342243#issuecomment-2395193422
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your issue. It helped me understand why the startup was taking so long.

Following your suggestion, I used `kill -s SIGABRT` and found that the following error is logged by default:
```
ERROR    Unable to collect metrics from Restic. Exception: Error executing restic stats command: unable to open cache: unable to locate cache directory: neither $XDG_CACHE_HOME nor $HOME are defined
```
It appears that restic requires a cache directory. Since I would like to avoid running the service as `root`, I am using the following workaround:
```
  systemd.services.prometheus-restic-exporter = {
    environment.RESTIC_CACHE_DIR = "/var/cache/restic-exporter";
    serviceConfig.CacheDirectory = "restic-exporter";
  };
```
