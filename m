From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: warn on ambiguous password settings
Date: Tue, 20 Feb 2024 09:55:20 +0000
Message-ID: <287506.c1953850908@nixpkgs.nixlore.dev>
In-Reply-To: <287506@nixpkgs.nixlore.dev>
References: <287506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287506#issuecomment-1953850908
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I did a small test on one of my VMs. First, I created a user like this:

```nix
{
  users.users.snens = {
    password = "abcdefg";
    isNormalUser = true;
  };
}
```

As expected, the user `snens` has the password `abcdefg`.
Then, I changed the expression like this:

```nix
{
  users.users.snens = {
    hashedPasswordFile = "/this/path/does/not/exist";
    isNormalUser = true;
  };
}
```

The activation script warned me about the file not existing, but activation went through. After that the password was still `abcdefg`, so I wasn't locked out of the user.

Are you maybe using impermanence and/or mutable users?

> but is there a way i can silence the warning for my own usecase

I'm not aware of being able to silence the warning in particular. You can forcefully disable _all_ warnings via `warnings = lib.mkForce [];`, but I'm pretty sure that this is not want you want.

But that's a good point, maybe it should be possible to acknowledge/silence certain warnings, but this is something that should be fixed at a larger scale. cc @infinisil @roberth for that.
