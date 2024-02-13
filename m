From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: make user configurable
Date: Tue, 13 Feb 2024 19:16:55 +0000
Message-ID: <287873.c1942219909@nixpkgs.nixlore.dev>
In-Reply-To: <287873@nixpkgs.nixlore.dev>
References: <287873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287873#issuecomment-1942219909
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this is actually something I wanted to work for quite some time now.

We need better interaction with secret management solutions and secret bootstrapping (especially for hardcoded default fallback values like `jwt_secret`/`LLDAP_JWT_SECRET_FILE`[^1]).

However, I feel like that in the past discussion here, there has been some misunderstanding I would like to try to clarify.

`LoadCredential=` is not specific to one secret management solution.
It's the thing that is implemented in systemd and what more and more nixos modules use and leverage.

It requires the secret file in question to be only read by `root` (because systemd) and then provides that file r/o to a service, in a different path, readable by whatever service user is used.
This works with `DynamicUser=true` as well.

https://systemd.io/CREDENTIALS/ and https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#LoadCredential=ID:PATH go into great detail about this.

I would very much prefer `LoadCredential=` for the secret management we decide on for `nixos/lldap`.

Some modules[^2], that may need a "real" user (instead of `DynamicUser`) depending on how the service ends up being set up, use a middle ground, where `systemd.services.<name>.serviceConfig.DynamicUser` is `lib.mkDefault`ed.
This way users are able to override this without having to use `lib.mkForce` by simply setting `systemd.services.<name>.serviceConfig.DynamicUser = false;`.

And if some might want `DynamicUser=false` (despite a good `LoadCredential` abstraction), they can create that very user themselves, when needed.

I don't think the module needs dedicated options for `DynamicUser` and `user/group` because of this, but rather a different abstraction.

cc @bendlas (the other nixos/lldap maintainer)

[^1]: https://github.com/lldap/lldap/blob/v0.5.0/server/src/infra/configuration.rs#L76-L77
[^2]: https://github.com/NixOS/nixpkgs/blob/4ee752288b1c98d7a01ffaddc71d937e63671f18/nixos/modules/services/web-servers/garage.nix#L90
