From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grafana-alloy: init at 1.1.1
Date: Thu, 06 Jun 2024 18:25:54 +0000
Message-ID: <317741.rc1630020484@nixpkgs.nixlore.dev>
In-Reply-To: <317741.patch.255eb15db319@nixpkgs.nixlore.dev>
References: <317741@nixpkgs.nixlore.dev> <317741.patch.255eb15db319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317741#discussion_r1630020484
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  tags = [
> +    "nonetwork" # disable network tests
> +    "nodocker" # disable docker tests
> +    "netgo"
> +    "builtinassets"
> +    "promtail_journal_enabled"
> +  ];

`nonetwork` and `nodocker` are test-only tags and should be moved to `checkFlags`, as they would otherwise show up in `alloy --version`:

```shell
# before:
# result/bin/alloy --version
alloy, version v1.1.1 (branch: v1.1.1, revision: v1.1.1)
  build user:       nix
  build date:       1980-01-01T00:00:00Z
  go version:       go1.22.3
  platform:         linux/amd64
  tags:             nonetwork,nodocker,netgo,builtinassets,promtail_journal_enabled

# after:
# result/bin/alloy --version
alloy, version v1.1.1 (branch: v1.1.1, revision: v1.1.1)
  build user:       nix
  build date:       1980-01-01T00:00:00Z
  go version:       go1.22.3
  platform:         linux/amd64
  tags:             netgo,builtinassets,promtail_journal_enabled
```

```suggestion
  tags = [
    "netgo"
    "builtinassets"
    "promtail_journal_enabled"
  ];

  checkFlags = [
    "-tags nonetwork" # disable network tests
    "-tags nodocker" # disable docker tests
  ];
```

`nonetwork` and `nodocker` looks mostly like a leftover from `grafana-agent` tbh.
The checkPhase runs with and without those flags successfully and don't /actually/ require network nor docker (yet?).
But since upstream has them in their CI as well, and they don't do harm, we should probably just keep them.
