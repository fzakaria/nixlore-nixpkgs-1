From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Mon, 14 Apr 2025 09:30:51 +0000
Message-ID: <398523.c2801081850@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-2801081850
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran down a rabbithole going to blame automount for it. But it seems to be something more general.
I don't know how to flag the report properly and need your help changing it.

What I found is:
I am able to reproduce the issue without automounts.

Going to a generation with this configuration works:
```
  fileSystems."/tomb" = {
    device = "//nax/tomb";
    fsType = "cifs";
    options = [ "noauto, user=user,credentials=/home/user/.smb-secrets,workgroup=lan,uid=1000,gid=100"  ];
  };
```
and switching afterwards to a generation with this config:
```
  fileSystems."/tomb" = {
    device = "//nax/tomb";
    fsType = "cifs";
    options = [ "user=user,credentials=/home/user/.smb-secrets,workgroup=lan,uid=1000,gid=100"  ];
  };
```
causes similar issues:
```
activating the configuration...
setting up /etc...
reloading user units for user...
restarting sysinit-reactivation.target
Error: Failed to open unit file /nix/store/cis9xdif18mjy8issfgd0k2960256sn4-nixos-system-nixtop-desktop-24.11.20250412.26d499f/etc/systemd/system/tomb.mount

Caused by:
    No such file or directory (os error 2)
warning: error(s) occurred while switching to the new configuration

```
```
↳ systemctl list-units  | grep tomb
14.04.2025 11:24:03
<empty>
```
removing the whole mountpoint from my config doesnt help as well - same as outlined before.
