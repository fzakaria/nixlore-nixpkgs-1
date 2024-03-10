From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 10 Mar 2024 15:47:39 +0000
Message-ID: <292993.rc1518884800@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1518384201@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1518384201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518884800
X-GitHub-Login: wolfgangwalther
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

> The core problem behind this is that we just don't have a good configuration story for packages (as in, you can read from `config.services.foo` how service `foo` is configured, but you can't do the same for `pkgs.foo` out of the box), so this should be solved at a different level.

Yeah, that sums it up nicely.

> Yes, but I'd suggest to leave `jitSupport ? null` around for 1 release and raise a warning if it's not null (i.e. `true`/`false`). `enableJIT` should be set to `jitSupport` in that case, then. Sure, NixOS users won't even notice because they'll probably use the module, but I'm pretty sure there are a few nixpkgs users out there.
> 
> These package arguments not only have horrible discovery, but as a result also horrible (i.e. non-existant) ways to communicate changes (short of "This attribute isn't supposed to be part of this function argument").

Should this really be a warning? I'd be very likely to miss such a warning - and then suddenly have a non-JIT build, when I actually wanted a JIT-enabled build to happen. I think an error is a good thing - of course if we throw it ourselves, we can give a nice error message ("has been renamed to enableJIT...") instead of the default "unexpected argument" or however that reads.
