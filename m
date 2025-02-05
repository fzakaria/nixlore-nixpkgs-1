From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Wed, 05 Feb 2025 18:55:38 +0000
Message-ID: <376988.c2637765221@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2637765221
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'll need to collect the inputs exactly and pass them forward. Not only the system double. That's the very reason why I am so opposed to `apply`ing the elaboration - this makes it really hard to get to those original inputs, but it shouldn't be.

The problem is actually even worse: most of the time when we want the system/platform "inputs", we don't necessarily want the platforms configured via the _nixpkgs module_. Rather we want the inputs passed to _whatever_ nixpkgs instance happens to be in use by the module configuration.

In the strictest sense, the nixpkgs instance is the module arg `pkgs`, i.e.:
```nix
config._module.specialArgs.pkgs
or config._module.args.pkgs
```

To clarify: there is no guarantee that the `nixpkgs.*Platform` options were used to construct that nixpkgs instance, even though _most_ of the time they were.

On that basis, perhaps reading those options should produce a warning, clarifying that users probably want to read `pkgs.stdenv.*Platform` instead?

---

Additionally, if we need access to the un-elaborated input platform args, then these should be exposed as attrs on the nixpkgs instance, so that we could do something like:

```nix
pkgs.stdenv.hostPlatformInput
```
Or
```nix
pkgs.input.hostPlatform
```
Or something along those lines.

I'm more familiar with the nixpkgs module and I'm unfamiliar with pkgs/top-level, so I don't know the best approach to implementing something like that.

---

Finally, the issue of warning when an elaborated platform is assigned to the platform module options and/or asserting that a non-elaborated platform is passed to the top-level nixpkgs constructor.

I wonder if the best approach here is to have `lib.systems.elaborate` "tag" its output, e.g. with a `_type = "elaborated-platform"` attr? That way we can have a more reliable check than `platform ? parsed`.
