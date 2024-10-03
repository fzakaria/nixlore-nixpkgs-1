From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nexusmods-app won't start .desktop file
Date: Thu, 03 Oct 2024 20:02:11 +0000
Message-ID: <318567.c2392228811@nixpkgs.nixlore.dev>
In-Reply-To: <318567@nixpkgs.nixlore.dev>
References: <318567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318567#issuecomment-2392228811
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that 0.6.1 has made it to nixos-unstable, I'm curious if this issue is resolved?

Note that the upgrade notes mentioned in https://github.com/NixOS/nixpkgs/pull/331150 are also required; in particular you must "uninstall" any app state before upgrading:
```
NexusMods.App uninstall-app
```

And you'll also need to remove the old desktop entries:
```
rm ~/.local/share/applications/*nexus*.desktop
```
