From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Fri, 02 Aug 2024 14:32:24 +0000
Message-ID: <328258.rc1701933225@nixpkgs.nixlore.dev>
In-Reply-To: <328258.patch.4fb7cb4a2e4e@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.patch.4fb7cb4a2e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1701933225
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch b/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
> @@ -0,0 +1,40 @@
> [...]
> ++import os
> ++import json
> ++
> ++if "NIX_ATTRS_JSON_FILE" in os.environ:
> ++    with open(os.environ["NIX_ATTRS_JSON_FILE"], "r") as f:
> ++        NIX_ATTRS = json.load(f)
> ++else:
> ++    NIX_ATTRS = { "cmakeFlags": os.environ.get("cmakeFlags", "").split() }

if this makes vllm honour cmakeFlags, then we could probably remove my `substituteInPlace` and provide as a cmakeFlag. Not critical to change obviously.
