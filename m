From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate at build-time
Date: Mon, 27 Jan 2025 22:52:49 +0000
Message-ID: <377075.c2617066156@nixpkgs.nixlore.dev>
In-Reply-To: <377075@nixpkgs.nixlore.dev>
References: <377075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377075#issuecomment-2617066156
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sephii validating is a bit weird. `caddy validate` results into:

```
       > 2025/01/27 21:46:30.999 INFO    using config from file  {"file": "/nix/store/kz8lm6k81lsmziphpq0mfhdrv4nx049v-Caddyfile-formatted/Caddyfile"}
       > 2025/01/27 21:46:31.009 INFO    adapted config to JSON  {"adapter": "caddyfile"}
       > Error: setting up custom log 'log1': opening log writer using &logging.FileWriter{Filename:"/var/log/caddy/access-http:__localhost:8081.log", Mode:0x0, Roll:(*bool)(nil), RollSizeMB:0, RollCompress:(*bool)(nil), RollLocalTime:false, RollKeep:0, RollKeepDays:0}: mkdir /var: permission denied
```

it always wants to start and log the events, which can not work... so then i discovered `caddy adapt`, which validates the config itself. But somehow the json-test is not working any more, because of:

```
       last 1 log lines:
       > Error: Unexpected '{' on a new line; did you mean to place the '{' on the previous line?, at /nix/store/f2927acpq53srgy3sl722ssqj4yrn60k-caddy.json:10
       For full logs, run 'nix log /nix/store/b6ccpz1rfqvnj4ysdm4qmf5m4wb7r4vd-validate-caddy-config.drv'.
```

but the config is a valid json... not sure why caddy does this: https://github.com/caddyserver/caddy/blob/9996d6a70ba76a94dfc90548f25fbac0ce9da497/caddyconfig/caddyfile/parse.go#L656
