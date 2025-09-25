From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submodule: deprecate the submodule family
Date: Thu, 25 Sep 2025 15:45:23 +0000
Message-ID: <377718.c3334814227@nixpkgs.nixlore.dev>
In-Reply-To: <377718@nixpkgs.nixlore.dev>
References: <377718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377718#issuecomment-3334814227
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Submodules are fundamentally a bit of a weird type.

- The _definitions_ are modules.
- The _merge_ imports them into a configuration (`evalModules` or `extendModules`).
- The _final value_ is **not** a module; it's the result of evaluating the modules as a configuration (and taking its `config`).

...So the appropriate name depends on which aspect you wish to describe: Should the name describe the definitions? Or should it describe the final value? Or should it represent the whole thing end-to-end?

In my mind, "submodule" represents the definitions well, but it obfuscates what the final value is.

I think "sub-configuration" better represents the whole type end-to-end, but I still worry it could be overly verbose or too much jargon.
