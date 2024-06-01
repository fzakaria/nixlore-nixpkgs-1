From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services/loki: Configuration verification
Date: Sat, 01 Jun 2024 02:06:09 +0000
Message-ID: <293088.c2143217233@nixpkgs.nixlore.dev>
In-Reply-To: <293088@nixpkgs.nixlore.dev>
References: <293088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293088#issuecomment-2143217233
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martijnboers thanks for sharing your config in that gist. That's incredibly helpful for reproducing and understanding your issue.

I don't see how those validation errors are false positives though.

All those keys/fields/values that throw errors are have been deprecated and removed from loki `v3.0.0`.
See https://github.com/NixOS/nixpkgs/pull/304060 or [NixOS 24.05's release notes](https://nixos.org/manual/nixos/stable/release-notes#sec-release-24.05-incompatibilities).

What makes me believe that this isn't a false positive is, that even if you skip the validation, `loki.service` will not be able to start due to the same error:

```
loki[647]: failed parsing config: /nix/store/nzb5rshhyy2bcw7hm1ag9arh19ai9pbc-loki-config.json: yaml: unmarshal errors:
loki[647]:   line 4: field max_look_back_period not found in type config.ChunkStoreConfig
loki[647]:   line 12: field shared_store not found in type compactor.Config
loki[647]:   line 29: field max_transfer_retries not found in type ingester.Config
loki[647]:   line 57: field shared_store not found in type boltdb.IndexCfg. Use `-config.expand-env=true` flag if you want to expand environment variables in your config file
systemd[1]: loki.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: loki.service: Failed with result 'exit-code'.
```

and your workaround setting `services.loki.extraFlags = ["-v"];` does not work either, because `-v` isn't a valid flag:

```
loki[646]: flag provided but not defined: -v
loki[646]: Run with -help to get list of available parameters
systemd[1]: loki.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
systemd[1]: loki.service: Failed with result 'exit-code'.
```

See

```
❯ loki -v
flag provided but not defined: -v
Run with -help to get list of available parameters
```
