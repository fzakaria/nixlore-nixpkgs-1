From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: add readme with eol-policy
Date: Sun, 09 Jun 2024 12:38:21 +0000
Message-ID: <317281.c2156517206@nixpkgs.nixlore.dev>
In-Reply-To: <317281@nixpkgs.nixlore.dev>
References: <317281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317281#issuecomment-2156517206
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But at the end of the day, I think we'll have to link it to anyone who asks anyways.

No matter where it ends up, I'd put a link to it in `postgresql/default.nix` here:

```diff
+  # Before removing major versions, check the EOL policy at ...
   versions = {
     postgresql_12 = ./12.nix;
     postgresql_13 = ./13.nix;
     postgresql_14 = ./14.nix;
     postgresql_15 = ./15.nix;
     postgresql_16 = ./16.nix;
   };
```

This would be visible to anyone removing v12, no matter where the docs are.

> I think it's where I would've put it and having it in a manual kinda makes sense.

If we do the above, it comes down to: Where *else* could this policy be good to know?

Imho, the best place in `doc/` would be... not in `doc/`, but in `nixos/modules/services/databases/postgresql.md` - because when I run postgresql as a service and am concerned about upgrading between major versions (which is documented there, too), I'd also be interested in **when** I have to do that.

Agreed?
