From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opentelemetry-collector-contrib
Date: Thu, 05 Dec 2024 15:38:42 +0000
Message-ID: <356708.c2520656094@nixpkgs.nixlore.dev>
In-Reply-To: <356708@nixpkgs.nixlore.dev>
References: <356708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356708#issuecomment-2520656094
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~It's not super clear to me why `obc` doesn't work on macOS~

opentelemetry-collector is fine
```
$ nix-build -A opentelemetry-collector-contrib.src
ls /nix/store/826c7yhicwki16hp9n20xzjp6cw0ypnr-otelcol-contrib
components.go	go.mod		go.sum		main.go		main_others.go	main_windows.go
$ nix-build -A opentelemetry-collector-contrib
<snip>
Building subPackage .
vendor/github.com/open-telemetry/opentelemetry-collector-contrib/exporter/azuremonitorexporter/factory.go:13:2: cannot find module providing package github.com/microsoft/ApplicationInsights-Go/appinsights: import lookup disabled by -mod=vendor
vendor/github.com/open-telemetry/opentelemetry-collector-contrib/exporter/azuremonitorexporter/channels.go:6:8: cannot find module providing package github.com/microsoft/ApplicationInsights-Go/appinsights/contracts: import lookup disabled by -mod=vendor
vendor/github.com/open-telemetry/opentelemetry-collector-contrib/internal/sqlquery/db_client.go:14:2: cannot find module providing package github.com/microsoft/go-mssqldb: import lookup disabled by -mod=vendor
vendor/github.com/open-telemetry/opentelemetry-collector-contrib/internal/sqlquery/db_client.go:15:2: cannot find module providing package github.com/microsoft/go-mssqldb/integratedauth/krb5: import lookup disabled by -mod=vendor
````

Using `proxyVendor = true;` doesn't seem to help.

I'm out of time for more investigation until next Friday
