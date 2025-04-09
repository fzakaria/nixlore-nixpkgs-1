From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pinchflat
Date: Wed, 09 Apr 2025 16:48:03 +0000
Message-ID: <351127.c2790370036@nixpkgs.nixlore.dev>
In-Reply-To: <351127@nixpkgs.nixlore.dev>
References: <351127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351127#issuecomment-2790370036
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, looks like it is a permission issue (sort of):

```
14:35:46.037 [error] yt-dlp download error for media item #1: "ERROR: unable to create directory [Errno 30] Read-only file system: '/srv/pinchflat/Ryan George Extra Plus!'\n"

[...]

15:03:32.864 [error] yt-dlp download error for media item #99: "ERROR: unable to create directory [Errno 30] Read-only file system: '/var/testare/pinchflat/Taskmaster'\n"
```

I also encountered this error, but was under the impression that it was because I was trying to save to my NAS, and needed to assign the appropriate group to the dynamic user. I ended up putting this:

```nix
users.users.pinchflat = {
  isSystemUser = true;
  group = "nas";
};
systemd.services.pinchflat.serviceConfig.User = "pinchflat";
systemd.services.pinchflat.serviceConfig.DynamicUser = lib.mkForce false;
```

into my config after the following: 

```nix
systemd.services.pinchflat.serviceConfig.SupplementaryGroups = [ "nas" ];
```

failed to work, thinking I was just a "special case" with the cifs mount and related permission issues.

However, if this is a common problem (as you experiencing the same/a similar problem suggests), then maybe this is not the case.
