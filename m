From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentelemetry-collector-releases: init at 0.114.0
Date: Mon, 02 Dec 2024 15:16:08 +0000
Message-ID: <357386.c2511813578@nixpkgs.nixlore.dev>
In-Reply-To: <357386@nixpkgs.nixlore.dev>
References: <357386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357386#issuecomment-2511813578
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to fail on macos?

```
> vendor/github.com/open-telemetry/opentelemetry-collector-contrib/exporter/azuremonitorexporter/factory.go:13:2: cannot find module providing package github.com/microsoft/ApplicationInsights-Go/appinsights: import lookup disabled by -mod=vendor
       > vendor/github.com/open-telemetry/opentelemetry-collector-contrib/exporter/azuremonitorexporter/channels.go:6:8: cannot find module providing package github.com/microsoft/ApplicationInsights-Go/appinsights/contracts: import lookup disabled by -mod=vendor
       > vendor/github.com/open-telemetry/opentelemetry-collector-contrib/internal/sqlquery/db_client.go:14:2: cannot find module providing package github.com/microsoft/go-mssqldb: import lookup disabled by -mod=vendor
       > vendor/github.com/open-telemetry/opentelemetry-collector-contrib/internal/sqlquery/db_client.go:15:2: cannot find module providing package github.com/microsoft/go-mssqldb/integratedauth/krb5: import lookup disabled by -mod=vendor
       For full logs, run 'nix log /nix/store/k8w1766nd169v3p2i4fvh7qq8kaz4ssc-otelcol-contrib-0.114.0.drv'.
```

https://github.com/cachix/devenv/actions/runs/12087806335/job/33714468811?pr=1489
