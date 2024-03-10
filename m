From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 10 Mar 2024 13:21:17 +0000
Message-ID: <292993.rc1518849817@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1518384201@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1518384201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518849817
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

> So, the way I thought about this was: we effectively have two variants of postgresql packaged, JIT and non-JIT (and multiple releases, but those can be found out via `.version`) and I think it doesn't hurt to expose the (rather prominent) detail of the package.

I fully agree with that part and had already added 88db20bc58d8c96c4938e796c147535a57782be3 in #293996. This makes it much more visible with what kind of package your dealing with.

> One thing I could imagine is a reusable module that expects to have a JIT variant for $service and asserts against that. It's not the reponsibility of that module to set the postresql package if it's for a different service and I don't think you want that because you'll run into issues quickly then when you'll need to patch the package on your own.

I can't follow that reasoning, yet. I'm not saying it's wrong - I just don't see it. Personally, I could see more benefit in exposing `enableSystemd` or `enablePython`, because those actually functionally change PostgreSQL's behavior. Certain things will/won't work with those features enabled or disabled.

But JIT support doesn't change PostgreSQL functionally, afaik. It will still support all the same things and give all the same answers - just maybe faster or slower when doing so. I can't see any downstream package which should depend on that implementation detail in the way they work.

btw, just noting: Should we maybe rename `jitSupport` to `enableJIT` for consistency? I think it makes a lot of sense to have all those additional arguments in a `enableX` / `disableX` pattern to make it less likely to have naming conflicts with actual packages.
