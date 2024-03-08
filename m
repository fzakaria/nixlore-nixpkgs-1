From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Fri, 08 Mar 2024 22:38:28 +0000
Message-ID: <292993.rc1518384201@nixpkgs.nixlore.dev>
In-Reply-To: <292993.patch.01444957bad7@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.patch.01444957bad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518384201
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

I'm wondering if we should still expose `jitSupport` here, that's the easiest way for other packages to check if postgresql is built with or without that.
