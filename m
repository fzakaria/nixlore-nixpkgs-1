From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL hardening option invalid when `dataDir` is set to `/var/lib/postgresql`
Date: Wed, 08 Jan 2025 07:19:15 +0000
Message-ID: <371680.c2576912369@nixpkgs.nixlore.dev>
In-Reply-To: <371680@nixpkgs.nixlore.dev>
References: <371680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371680#issuecomment-2576912369
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Line 635 in the link you gave me is `LockPersonality`, I don't think this is related. Please give a link to a revision and line.

The link in OP is actually to a revision and line, it's about line 663.

> That being said, is ReadWritePaths set correctly?

The code snippet is exactly about that, and I must say the asymmetry here is confusing:

```nix
          (mkIf (cfg.dataDir != "/var/lib/postgresql") {
[...]
          (mkIf (cfg.dataDir == "/var/lib/postgresql/${cfg.package.psqlSchema}") {
```

I don't understand what those conditions are about, could someone elaborate?
