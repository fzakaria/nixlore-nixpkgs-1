From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapNeovimUnstable: configure plugins via lua code instead of vimL
Date: Sat, 03 May 2025 20:18:41 +0000
Message-ID: <402968.c2848790259@nixpkgs.nixlore.dev>
In-Reply-To: <402968@nixpkgs.nixlore.dev>
References: <402968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402968#issuecomment-2848790259
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  if the semantics for the old key should be changed. 

defaulting to lua is also something I would like to do but it's a bit tough to do in the nixpkgs context. We better add a `doCheck` in the wrapper that checks the generated config first and foremost. We would need to introduce a `vimlConfig` with a warning to rename `config` to `vimlConfig`  or remove config altogether so one has to update to `luaConfig` or `vimlConfig`.
Ideally we need to sync with home-manager so that they use the same keywords so as not to make things more complex.

As we make the config more complex, leveraging the nixpkgs module system miht be a nice idea https://github.com/NixOS/nixpkgs/issues/358552
