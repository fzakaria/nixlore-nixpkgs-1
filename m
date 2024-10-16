From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: make `serverSettings.db_path` writeable
Date: Wed, 16 Oct 2024 09:27:30 +0000
Message-ID: <323676.r2371799260@nixpkgs.nixlore.dev>
In-Reply-To: <323676@nixpkgs.nixlore.dev>
References: <323676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323676#pullrequestreview-2371799260
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

merging this as-is makes sense to me to allow setting this option in the first place. currently, even with `lib.mkForce`, i'm getting the following error:

```
[ERROR]   stderr)        error: The option `containers.webserver.services.kanidm.serverSettings.db_path' is read-only, but it's set multiple times. Definition values:
[ERROR]   stderr)        - In `/nix/store/bjg8zxy01chf90zqn8jw8dq6nx8wnv83-source/nixos/modules/services/security/kanidm.nix': "/var/lib/kanidm/kanidm.db"
[ERROR]   stderr)        - In `/nix/store/a2gnsay8asfn2kqghz12nhw196cnmf8h-source/nixos/modules/virtualisation/nixos-containers.nix': "/var/lib/kanidm/db/kanidm.db"
```

this is when i'm trying to write expressions that deal with the read-only path issue -- which is different from the read-only nixos module option.

Reviewed-by: steveej <steveej@users.noreply.github.com>
