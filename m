From: "busyboredom" <busyboredom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: Add optional global read capability
Date: Thu, 11 Apr 2024 13:24:03 +0000
Message-ID: <303253.c2049687946@nixpkgs.nixlore.dev>
In-Reply-To: <303253@nixpkgs.nixlore.dev>
References: <303253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303253#issuecomment-2049687946
X-GitHub-Login: busyboredom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> everyone on the machine (even nobody), would be able to read the sensitive files of other users.

Only the user(s) with access to the wrapped restic can use it. So if you do:
```
users.users.alice = {
  isNormalUser = true;
};

users.users.bob = {
  isNormalUser = true;
};

services.restic.backup.elevated-backup = {
   ...    
    user = "alice";
    repository = userRepository;
    elevatedReadPermission = true;
};
```

Then Alice will have access to user data through restic, but bob will not. The idea is that Alice would be a single-purpose system user just for backups. Without my change, alice has to be root.
