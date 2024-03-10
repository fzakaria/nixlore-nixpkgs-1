From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 10 Mar 2024 15:41:43 +0000
Message-ID: <292993.rc1518883146@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1518384201@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1518384201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518883146
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -0,0 +1,320 @@
> [...]
> +    passthru = let
> +      this = self.callPackage generic args;
> +      jitToggle = this.override {
> +        jitSupport = !jitSupport;
> +      };
> +    in
> +    {
> +      psqlSchema = lib.versions.major version;

> But JIT support doesn't change PostgreSQL functionally, afaik

To my knowledge, yes. But modules warning in case of unsuitable configurations is still a legit use-case (and I can certainly imagine applications where you want that).

> Personally, I could see more benefit in exposing enableSystemd or enablePython

I think you're right.
Postgresql extensions have a nice way to discover that and if you really need it you can still use `hasInfix "-jit-"`.

The core problem behind this is that we just don't have a good configuration story for packages (as in, you can read from `config.services.foo` how service `foo` is configured, but you can't do the same for `pkgs.foo` out of the box), so this should be solved at a different level.

> btw, just noting: Should we maybe rename jitSupport to enableJIT for consistency

Yes, but I'd suggest to leave `jitSupport ? null` around for 1 release and raise a warning if it's not null (i.e. `true`/`false`). `enableJIT` should be set to `jitSupport` in that case, then. Sure, NixOS users won't even notice because they'll probably use the module, but I'm pretty sure there are a few nixpkgs users out there.

These package arguments not only have horrible discovery, but as a result also horrible (i.e. non-existant) ways to communicate changes (short of "This attribute isn't supposed to be part of this function argument").
