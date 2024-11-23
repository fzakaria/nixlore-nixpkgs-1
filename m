From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: split isSystemUser/isNormalUser and uid check into two
Date: Sat, 23 Nov 2024 09:06:10 +0000
Message-ID: <357944.c2495409384@nixpkgs.nixlore.dev>
In-Reply-To: <357944@nixpkgs.nixlore.dev>
References: <357944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357944#issuecomment-2495409384
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this, and it works as intended, however, shouldn't we also include such assertions for `isSystemUser` if it is equal or above 1000?

This is the cases I ran.

```nix
  users.users.testing = {
    group = "testing";

    # fails - good
    # isNormalUser = true;
    # uid = 100;

    # passes - good
    # isNormalUser = true;
    # uid = 1000;

    # fails - good
    # isNormalUser = true;
    # isSystemUser = true;
    # uid = 1000;

    # passes - should fail????
    # isSystemUser = true;
    # uid = 1001;
  };

  users.groups.testing = {};
```
