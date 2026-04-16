From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Thu, 16 Apr 2026 08:33:38 +0000
Message-ID: <398667.c4258537717@nixpkgs.nixlore.dev>
In-Reply-To: <398667@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#issuecomment-4258537717
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I first want to say, great work and that this looks mostly fine! But I have two concrete concerns and one packaging question:

1. I don’t think https://github.com/tale/headplane/issues/310 is actually fixed here? The module still appears to generate an `oidc` block from defaults and only filters out null values, which matches the upstream bug report about empty/default OIDC fields being serialized. 
2. `integration.agent.executable_path` looks suspicious for 0.6.1. AFAICT upstream added that config field in 0.7.0-beta.1; the v0.6.1 config used `integration.agent.pre_authkey` instead. Also, `integration.agent.package` looks like a NixOS-internal option and probably should not live under the serialized settings tree. Please take a gander at https://github.com/tale/headplane/issues/455 to ensure it is accounted for (either explicitly or by stating it is not relevant for this nixpkg version and nixos module anymore).
3. Packaging-wise: is splitting `headplane` and `headplane-agent` reasonable? One acceptable alternative could be to have a `passthru.agent`and have an `agent.nix` under the same `headplane` directory (which also means that `src` wouldn't be duplicated since it would be passed directly to `agent.nix`. It can, however, make sense to expose both in the tree since the agent is optional and potentially be run without the UI? I'm not to familiar with the Go packaging but I believe that `headplane-agent` should, at any rate, explicitly use `subPackages = [ "cmd/hp_agent" ]`.
