From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Tue, 07 May 2024 09:03:21 +0000
Message-ID: <289593.c2097805030@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#issuecomment-2097805030
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should:
> 
> 1. Remove `lib.mkDefault` from `systemd-confinement`'s `RootDirectory=` to get a build-time error, or maybe use `lib.mkForce`?

Is the issue the `RootDirectory` option or is it because we now set `ReadOnlyPaths`?

> 2. Add an assertion in `systemd-confinement` checking that there is no `"/"` in `TemporaryFileSystem`'s list.
> 3. Make `services.public-inbox` only set `RootDirectory=` and `TemporaryFileSystem=/` when `confinement` is not enabled. I'll prepare a PR for that, though I'll much prefer to just have `confinement` enabled by default on that service…

We also have a fourth option that is similar to the second: Check whether there is `/` in `TemporaryFileSystem` and if that's the case[^1] we remove it from `ReadOnlyPaths`.

This however is a corner case which we'd be optimising for in the confinement module, which I'm not sure would be the right place. If it's something that would generally make sense in conjunction with the confinement module I'd say it's fine, but I have a hard time coming up with such a scenario.

So I'd probably opt for the third option and only set those options without confinement enabled.

Is there a feature (or bugfix) that's missing in the confinement module which is preventing it from being enabled by default on that module?

[^1]: This is me *assuming* the failure is due to the `ReadOnlyPaths` setting, I haven't verified this.
