From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 06 Aug 2024 21:37:35 +0000
Message-ID: <324911.c2272195219@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2272195219
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, `extraInstallCommands` exists.

I now feel extremely stupid for trying to patch the python builder. I could just get the Bootspec from the path grepped from the `init=` value in each generation, and check if the `org.xenproject.bootspec.v1` extension exists per-generation. If it does, use that boot.json to produce a `xen-generation-NUMBER.conf`, a `xen.cfg`, and copy over the `xen.efi` from the Bootspec value.

I'm far more comfortable with bash, and I can stop butting heads with a script that never really concerned me.
