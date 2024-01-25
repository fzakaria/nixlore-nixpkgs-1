From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apparmor service fails to start after nixos-rebuild switch
Date: Thu, 25 Jan 2024 01:25:13 +0000
Message-ID: <273164.c1909193503@nixpkgs.nixlore.dev>
In-Reply-To: <273164@nixpkgs.nixlore.dev>
References: <273164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273164#issuecomment-1909193503
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, adding this to configuration.nix appears to work:

```
security.apparmor.policies.dummy.profile = ''
    /dummy {
    }
  '';
```

After this, the first nixos-rebuild switch will still cause the issue (because the profile is not installed yet). But on the second and subsequent nixos-rebuilds, there is no error message on my system.

Can someone else try it and see if it works on their system too? If so, it may help to figure out the proper solution.
