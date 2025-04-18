From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugin.victoriametrics-metrics-datasource: 0.13.1 -> 0.14.0
Date: Fri, 18 Apr 2025 20:47:42 +0000
Message-ID: <388716.r2779389861@nixpkgs.nixlore.dev>
In-Reply-To: <388716@nixpkgs.nixlore.dev>
References: <388716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388716#pullrequestreview-2779389861
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For the commit and PR titles, I think the correct namespace is `grafanaPlugins` and not `grafanaPlugin`:

```shellSession
$ nix-build -A grafanaPlugin.victoriametrics-metrics-datasource
error: attribute 'grafanaPlugin' in selection path 'grafanaPlugin.victoriametrics-metrics-datasource' not found
       Did you mean grafanaPlugins?
$ nix-build -A grafanaPlugins.victoriametrics-metrics-datasource
/nix/store/3vd4795wcjj01p97lmikjcp0lbgad61n-victoriametrics-metrics-datasource-0.14.0
```

That's why Ofborg is [not building the package](https://github.com/NixOS/nixpkgs/pull/388716/checks?check_run_id=40448193647).

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
