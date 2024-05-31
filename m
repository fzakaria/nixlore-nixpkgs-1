From: "noisesfromspace" <noisesfromspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services/loki: Configuration verification
Date: Fri, 31 May 2024 21:07:51 +0000
Message-ID: <293088.c2142979377@nixpkgs.nixlore.dev>
In-Reply-To: <293088@nixpkgs.nixlore.dev>
References: <293088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293088#issuecomment-2142979377
X-GitHub-Login: noisesfromspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this gist: https://gist.github.com/rickhull/895b0cb38fdd537c1078a858cf15d63e

But I've been receiving these validation errors:

```
error: builder for '/nix/store/2jfsfzivacb131n4fgv8yih0n57b29jm-validate-loki-conf.drv' failed with exit code 1;
       last 5 log lines:
       > failed parsing config: /nix/store/qjv2d3c0szmj24i0l3r3wmm96darryzi-loki-config.json: yaml: unmarshal errors:
       >   line 4: field max_look_back_period not found in type config.ChunkStoreConfig
       >   line 12: field shared_store not found in type compactor.Config
       >   line 29: field max_transfer_retries not found in type ingester.Config
       >   line 57: field shared_store not found in type boltdb.IndexCfg. Use `-config.expand-env=true` flag if you want to expand environment variables in your config file
```

For now I've set `extraFlags` to `["-v"]` to bypass the validation as it does work for me. Just a heads-up to whoever is looking here.
