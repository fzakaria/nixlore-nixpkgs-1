From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sat, 09 Mar 2024 08:57:15 +0000
Message-ID: <292993.rc1518538832@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1518384201@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1518384201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518538832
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

I'm struggling to find a use-case where that would be important. I identified 3 scenarios, so far:
- When using `postgresql`, it's not really relevant to know whether it was built with or without JIT - instead you'll want to ensure it is / is not. This can be done with `.withJIT` / `.withoutJIT` on the package, which will give you consistent results.
- When building something with `postgresql`, you either:
  - link against `libpq`, so use front-end code only. JIT is not relevant in that case, I think.
  - or you link against server-code, in which case it's important to know about `jitSupport`. But all those cases I know about are extension, so in the `postgresql.pkgs`, which will receive `jitSupport` as part of their arguments directly.

Do you have a use-case where `postgresql.jitSupport` would be required in mind already?
