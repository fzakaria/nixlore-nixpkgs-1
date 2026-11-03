From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Tue, 03 Nov 2026 23:24:51 +0000
Message-ID: <263295.r5760814542@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#pullrequestreview-5760814542
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I agree with @jaredmontoya that this makes more sense to condition on `system.stateVersion`.

In particular I suggest to introduce an option like `environment.enableDefaultPackages`, defaulting to `false` with newer `system.stateVersion`, and `true` otherwise. Iff the option is `false`, the default value of `environment.defaultPackages` is set to `[]`. This then means future default configurations won't have the packages installed by default, while old users have to explicitly migrate by changing `stateVersion`.

Deprecation of `defaultPackages` is really an orthogonal issue, but you can do it at the same time with a simple `mkRenamedOptionModule`, while moving the default value to `environment.systemPackages` directly.
