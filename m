From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage, buildPythonApplication: make doCheck default less confusing
Date: Sat, 04 May 2024 23:36:50 +0000
Message-ID: <308377.c2094501962@nixpkgs.nixlore.dev>
In-Reply-To: <308377@nixpkgs.nixlore.dev>
References: <308377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308377#issuecomment-2094501962
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt

> Here's the change that broke/changed the old default of `false` to `true`: [f7e28bf](https://github.com/NixOS/nixpkgs/commit/f7e28bf5d8181926e600a222cb70180519d09726)

Thanks a lot for finding it out! (#68244)

> We could also set `config.doCheckByDefault or true` as the default, so that it starts respecting the config value again. This should not cause rebuilds, unless you have the config set to `false`, but then you're probably always expecting massive rebuilds anyway.

According to [the documentation](https://nixos.org/manual/nixpkgs/unstable/#opt-doCheckByDefault), `config.doCheckByDefault` is "default to `false`", and "changing the default may cause a mass rebuild." AFAIK, it is unexpected for `doCheckByDefault = false` to cause rebuild.
