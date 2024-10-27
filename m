From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: plugin pg_embedding is no longer maintained
Date: Sun, 27 Oct 2024 16:25:44 +0000
Message-ID: <351306.rc1818135447@nixpkgs.nixlore.dev>
In-Reply-To: <351306.rc1818086818@nixpkgs.nixlore.dev>
References: <351306@nixpkgs.nixlore.dev> <351306.rc1818086818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351306#discussion_r1818135447
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_embedding.nix b/pkgs/servers/sql/postgresql/ext/pg_embedding.nix
> @@ -25,5 +25,6 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ ivan ];
>      platforms = postgresql.meta.platforms;
>      license = licenses.asl20;
> +    knownVulnerabilities = [ "As of Sept 29, 2023, the authors have abandoned the project and strongly encourage using pgvector, which is faster, has more functionality, and is actively maintained: check out the author's instructions to migrate at https://neon.tech/docs/extensions/pg_embedding#migrate-from-pg_embedding-to-pgvector" ];

> Or would you just remove it without that?

I think those `throw`s are fine. It's just a general trend that these should only exist when `config.allowAliases` is `true` to make it easier to evaluate whole attribute-sets (I think).

> In any case, we'd have to wait until 24.11 is branched off.

Uhh yeah, right. I really should add those dates to my calendar :clown_face: 

OTOH the rule was originally introduced to avoid disruptive changes while trying to stabilize master. cc @RossComputerGuy @wegank as RMs, what's your stance on removing leaf-packages that are dead in this phase? The release wiki doesn't go into much detail of what we mean with breaking changes and there's even a `Pre-release cleanup` section in https://nixos.github.io/release-wiki/Feature-Freeze-Announcement.html.

So, my suggestion is:

* if we get an ACK from the RMs, we kill the package now.
* if we get a NACK, we'll kill it right after branch-off. Even though knownVulnerabilities is supposed to be used for actual vulnerabilities only, I'm inclined to mark it as insecure (or broken) regardless.

WDYT @wolfgangwalther @longregen ?
