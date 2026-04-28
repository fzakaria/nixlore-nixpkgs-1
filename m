From: "StealthBadger747" <StealthBadger747@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Tue, 28 Apr 2026 05:40:37 +0000
Message-ID: <398667.c4332643461@nixpkgs.nixlore.dev>
In-Reply-To: <398667@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#issuecomment-4332643461
X-GitHub-Login: StealthBadger747
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @edwtjo, addressed these.

1. The generated config now filters empty attrsets as well as nulls, and `settings.oidc` defaults to `null`, so the module no longer serializes an OIDC block unless the user explicitly configures OIDC.

2. For the agent config:

- `integration.agent.package` was only needed by the NixOS module to choose the packaged agent binary, not by Headplane itself. I moved it to `services.headplane.agent.package`, so it is no longer emitted to Headplane’s YAML config.

- I kept `integration.agent.executable_path` because it is valid for v0.6.1: the v0.6.1 tag schema accepts it here: https://github.com/tale/headplane/blob/v0.6.1/app/server/config/schema.ts#L132-L140, and the v0.6.1 server uses it when spawning the agent here: https://github.com/tale/headplane/blob/v0.6.1/app/server/hp-agent.ts#L236-L249. So this is not relying on the 0.7.0-beta.1 schema.

- Good eye on tale/headplane#455. I changed the module so `integration.agent` is not emitted at all unless the agent is enabled. If it is enabled, the module now requires `pre_authkey_path`, so we avoid generating the startup-breaking agent config.

3. I kept `headplane-agent` split out for now because upstream’s flake exposes it separately and the module needs a package path for the optional helper. That said, I think it is not very useful independently; it is a helper spawned by Headplane rather than a standalone daemon. I’m happy to switch this to `headplane.passthru.agent` if preferred. The derivation now builds only `cmd/hp_agent` via `subPackages = [ "cmd/hp_agent" ];`. 

Validation:
- Default generated YAML has no `oidc` block and no `integration.agent` block.
- Enabled-agent YAML includes `executable_path` and `pre_authkey_path`, but no `package`.
- OIDC YAML is generated only when explicitly configured.
- `headplane-agent` installs only `bin/hp_agent`.
- Built both `headplane` and `headplane-agent` on x86_64-linux.
