From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sat, 09 Mar 2024 16:41:52 +0000
Message-ID: <292993.rc1518622824@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1518384201@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1518384201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518622824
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

So, the way I thought about this was: we effectively have two variants of postgresql packaged, JIT and non-JIT (and multiple releases, but those can be found out via `.version`) and I think it doesn't hurt to expose the (rather prominent) detail of the package.

One thing I could imagine is a reusable module that expects to have a JIT variant for $service and asserts against that. It's not the reponsibility of that module to set the postresql package if it's for a different service and I don't think you want that because you'll run into issues quickly then when you'll need to patch the package on your own.
