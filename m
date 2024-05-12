From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sun, 12 May 2024 22:02:24 +0000
Message-ID: <289593.c2106387723@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#issuecomment-2106387723
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 1. Remove `lib.mkDefault` from `systemd-confinement`'s `RootDirectory=` to get a build-time error, or maybe use `lib.mkForce`?
> 
> Is the issue the `RootDirectory` option or is it because we now set `ReadOnlyPaths`?

`public-inbox`'s `RootDirectory=/var/empty` is the problem.
It's unrelated to `ReadOnlyPaths=`.
It's a (silent) collision between `public-inbox` and `systemd-confinement` both  setting their own `RootDirectory=`, hence my suggestion to at least remove `lib.mkDefault` to make the collision visible at build-time.
I've pushed 3. in https://github.com/NixOS/nixpkgs/pull/311181 which tests `public-inbox`'s confinement and fixes it with the changes in this PR.

> > 2. Add an assertion in `systemd-confinement` checking that there is no `"/"` in `TemporaryFileSystem`'s list.
> > 3. Make `services.public-inbox` only set `RootDirectory=` and `TemporaryFileSystem=/` when `confinement` is not enabled. I'll prepare a PR for that, though I'll much prefer to just have `confinement` enabled by default on that service…
> 
> We also have a fourth option that is similar to the second: Check whether there is `/` in `TemporaryFileSystem` and if that's the case[1](#user-content-fn-1-a52fa1de105644658b8dac320abd0535) we remove it from `ReadOnlyPaths`.

Alas, changing `serviceConfig` settings depending on the **content** of other `serviceConfig` settings is not possible (infinite recursion).
That's why we had to resort to the `config.systemd.packages` hack for setting `InaccessiblePaths=` when `serviceConfig.PrivateTmp` is `false`.

> This however is a corner case which we'd be optimising for in the confinement module, which I'm not sure would be the right place. If it's something that would generally make sense in conjunction with the confinement module I'd say it's fine, but I have a hard time coming up with such a scenario.
I agree, I was just suggesting two more build-time checks, not to automatically change the configuration.
> 
> So I'd probably opt for the third option and only set those options without confinement enabled.

Yes, I've done 3. I leave it to you whether to do 1. and 2. or not, as this PR is already very good to merge for me, and having it merged before 2024-05-22 would bring it into `nixos-24.05`.

> Is there a feature (or bugfix) that's missing in the confinement module which is preventing it from being enabled by default on that module?

Yes, in the PR I had to change `RootDirectory=/var/empty` for `RootDirectory = "/run/confinement/public-inbox-${srv}";` and remove `TemporarySystem=/` which I set before because it was what `systemd-confinement` was using anyway.
