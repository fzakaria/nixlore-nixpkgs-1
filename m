From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Sat, 12 Jul 2025 20:08:30 +0000
Message-ID: <424594.c3066014408@nixpkgs.nixlore.dev>
In-Reply-To: <424594@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#issuecomment-3066014408
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We loose a little bit of expressiveness for list types. The only example I see is EMAIL_DOMAIN_ALLOWLIST which is separated by | instead of commas, so we would need to expose that as a string and not as a list

You can do the following:
```nix
type = types.listOf types.nonEmptyString;
apply = lib.concatStringsSep "|";
```
Querying this option would return the pipe-separated string, while adding to it would be a nice list. `apply` functions are evil in some context, but might make sense here. Mind you, i haven't looked much at the existing diff.
