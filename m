From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Tue, 03 Dec 2024 17:26:55 +0000
Message-ID: <350737.c2515169901@nixpkgs.nixlore.dev>
In-Reply-To: <350737@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#issuecomment-2515169901
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @ryan4yin :wave: 

i think this PR may have introduced some problems with the module - specifically [here](https://github.com/NixOS/nixpkgs/blob/ac35b104800bff9028425fec3b6e8a41de2bbfff/nixos/modules/services/databases/victoriametrics.nix#L140-L143):

```
        ExecStart = lib.escapeShellArgs (
          startCLIList
          ++ lib.optionals (cfg.prometheusConfig != null) [ "-promscrape.config=${prometheusConfigYml}" ]
        );
```

the `prometheusConfig` option isn't `nullable`, so this doesn't work - and specifically this causes problems for me because i set `promscrape.config` a file that isn't in the nix store (i dynamically generate it)

i think i consider this a regression so a PR to fix this would be justified for a backport to `stable` - do you agree?

i would love to hear your comments on this, thanks kindly!
