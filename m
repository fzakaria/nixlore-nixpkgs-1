From: "sjamaan" <sjamaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox "toast" desktop notifications don't draw properly
Date: Mon, 12 Feb 2024 08:12:19 +0000
Message-ID: <288236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288236
X-GitHub-Login: sjamaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When Firefox shows a desktop notification (the "toast" thing where a mini-window appears in the corner of a screen), the window contains a snapshot of the contents from the underlying window instead of a properly drawn window.

### Steps To Reproduce

1. Start Firefox
2. Go to a website which wants to show a desktop notification
3. observe that the notification doesn't show what it should

### Expected behavior

Properly drawn notification.

### Screenshots

Not much to see here. This is a terminal listing the contents of `/etc` in i3. If you look closely at the top of the window where the decoration is, you see a gray rectangle. This is where the notification is supposed to be showing.

![image](https://github.com/NixOS/nixpkgs/assets/128536/bec352ae-4270-4560-a21f-db9435542549)

If I press enter a few times, the contents stay in that window, and it becomes more obvious that the notification is holding on to the original contents of the underlying window (note the colored pixels at the bottom, and where `resolvconf.conf` gets cut off by the ghost window):

![image](https://github.com/NixOS/nixpkgs/assets/128536/0d092f35-c6cb-4df2-a897-8bfc8ee69b0e)


### Additional context

### Notify maintainers

@lovesegfault @mweinelt 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 23.11 (Tapir), 23.11.4166.20f65b86b648`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(sjamaan): `""`
 - channels(root): `"nixos-23.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288236
