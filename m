From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGis fails to start with an exception
Date: Thu, 19 Sep 2024 08:41:15 +0000
Message-ID: <341351.c2360380307@nixpkgs.nixlore.dev>
In-Reply-To: <341351@nixpkgs.nixlore.dev>
References: <341351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341351#issuecomment-2360380307
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ldesousa

> > warning: ignoring untrusted substituter 'https://geonix.cachix.org', you are not a trusted user.
> > warning: ignoring the client-specified setting 'trusted-public-keys', because it is a restricted setting and you are not a trusted user
>
> That's the issue. You are not trusted Nix user. Let me check how to fix it on Ubuntu.

Add yourself as user to `/etc/nix/nix.conf`.
```
trusted-users = <USERNAME>
```
and restart nix-daemon `sudo systemctl restart nix-daemon.service`
