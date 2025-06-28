From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Sat, 28 Jun 2025 12:45:21 +0000
Message-ID: <411958.c3015228930@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3015228930
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If people are using that, I don't think it's unrealistic that the goal is to actually run it on NixOS. Also, I think we'd get ourselves pretty quickly into a situation where we also lock out people doing `services.postgresql.package = import <nixpkgs/.../postgresql/generic.nix> {}` or whatever custom stuff.

But there are very realistic use-cases without NixOS, too: Most importantly using the new version in CI to test your own stuff against the new version well in advance. And that's very important to the PostgreSQL eco-system, and also to us: There is a reason the PostgreSQL contributors release a beta version about *four months in advance*. It's important for us to test against it. It's important for extension developers to test building against it, before the version is actually released. Otherwise bad, unintended, breaking changes can't be fixed anymore. And it also just delays the whole process even more: After a new major release it takes quite some time until all extensions are updated to be compatible with the new version.

We should not be part of the problem, but part of the solution. Especially as a package repository, where downstream projects depend on us for CI, development environments and dependency management. If anyone uses nixpkgs for that, they are essentially forced to roll their own in a complicated manner - or just wait out until the version has been released.

I'd argue we must make it a goal to always package the first beta once it's released. The timelines are also very favorable for us:
- Each year in May the beta is released
- Each year in September the final release happens

This means, that we can always sneak this into `nixpkgs-unstable` only. We only merge the new beta version after branch-off for xx.05. And we can easily merge the final version before branch-off for xx.11.

The more I think about it... the less reason I see to prevent people from using it via the NixOS module either. The beta is out there to be tested - so people should just do exactly that! NixOS users running on nixos-unstable and explicitly setting their `package = postgresql_18` (where `postgresql` is still on 17) must be able to do so. They opt in to that beta and it's fine.

Edit: As a compromise, there could be a NixOS eval *warning* when using the beta version in the module. This should be visible enough.
