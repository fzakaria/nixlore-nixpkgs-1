From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: syncthing w/ CAP_CHOWN and CAP_FOWNER
Date: Tue, 05 May 2026 22:56:19 +0000
Message-ID: <338485.c4383751387@nixpkgs.nixlore.dev>
In-Reply-To: <338485@nixpkgs.nixlore.dev>
References: <338485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338485#issuecomment-4383751387
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll ping on this issue; it would be nice to resolve it. Right now, copyOwnershipFromParent doesn't work unless syncthing is a privileged user (which is not the best practice).

I said this in the discourse:
```
For what it’s worth, I had this issue with many other services. So what I did instead is I tried replicating how debian does group permissions.

Create a group for your user and change your files and folders to have group ownership to that group. ‘chown -R user:user /home/user’

Add syncthing to your user group, this will allow syncthing to inherit your group permissions for any file/folder

Set all folders to have a sticky group (preventing syncthing from taking group ownership).
find /home/user -type d -exec chmod 2770 {}\;

Set the systemd service umask to 5007 (2770 mode) this makes the syncthing service preserve rw access to the group and created folders inherit the sticky gid
```

I use this:
```nix
users.groups.kyle.members = [ "syncthing" ... ]; # Gives syncthing access to my gid
users.users.kyle.homeMode = "2770"; # Sets the home permissions to sticky gid
systemd.services.syncthing.serviceConfig = {
  ProtectHome = lib.mkForce false; # allow the service write edit /home
  UMask = "0007"; # Files created by this service will respect gid, user, group and disable other
};
```
Then run:
`find /home/user -type d -exec chmod 2770 {}\;`
