From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Sun, 03 Nov 2024 09:36:29 +0000
Message-ID: <351647.c2453344325@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2453344325
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can tell, it is successfully saving and loading the config file to /var/lib/pentablet/conf/xppen/config.xml.

You're right, your config differs from the default. At first I thought only root can edit this file then I checked its permissions:

```sh
~ ❯ stat /var/lib/pentablet/conf/xppen/config.xml 
  File: /var/lib/pentablet/conf/xppen/config.xml
  Size: 191313    	Blocks: 376        IO Block: 4096   regular file
Device: 0,30	Inode: 350807306   Links: 1
Access: (0666/-rw-rw-rw-)  Uid: (    0/    root)   Gid: (    0/    root)
...
~ ❯ stat /var/lib/pentablet/conf/xppen           
  File: /var/lib/pentablet/conf/xppen
  Size: 74        	Blocks: 0          IO Block: 4096   directory
Device: 0,30	Inode: 350807305   Links: 1
Access: (0755/drwxr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
...
```

From this, other people can write to the file (that's why the app modifying this config works), but can't delete it (that's why importing doesn't work, it tries to delete the old config and put there the new one):

```sh
~ ❯ echo foo >> /var/lib/pentablet/conf/xppen/config.xml
~ ❯ rm /var/lib/pentablet/conf/xppen/config.xml     
rm: cannot remove '/var/lib/pentablet/conf/xppen/config.xml': Permission denied
```

I've updated the PR to set the permissions correctly. I know 777 looks insecure, but our other options are putting these files in the user's home (this should be done in home-manager, not in nixpkgs) or creating a user for xppen which seems like unnecessary complexity.

@damiankorcz Please either
1. fix the permission manually with `sudo chmod 777 /var/lib/pentablet/conf/xppen`
2. remove `/var/lib/pentablet`, force pull the changes to this PR and rebuild your system

Then try importing a config and see if it works.
