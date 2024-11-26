From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide better error message if there are multiple `/dev/disk/by-label/nixos`
Date: Tue, 26 Nov 2024 15:22:53 +0000
Message-ID: <359314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359314
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS installer's default is to mount `/` from `/dev/disk/by-label/nixos` (good idea).

But if you attach two (or multiple) such disks to the machine (e.g. to fix another machine, or in a cloud setting), a kernel panic arises due to the ambiguity when mounting `/`:

```
Mounting /dev/disk/by-label/nixos on / ...
stage 2 init script
Kernel panic - not syncing: Attemted to kill init!
```

![Screenshot from 2024-11-26 14-18-34](https://github.com/user-attachments/assets/1896b4fe-aa17-49e1-bf3c-872e62046812)

I think the code is this:

https://github.com/NixOS/nixpkgs/blob/d79beaac42ca94b3428197aa1bd82879a0669fbe/nixos/modules/system/boot/stage-1-init.sh#L655-L657

I think there are a couple things to improve in NixOS here:

* The ` not found` fromt the error message doesn't seem to appear in the output of my screenshot. Maybe the kernel panic does not flush the `stdout` to the console (serial on Azure in my case)?
  * also, shouldn't that go to `stderr`?
* Where is the error output of the `mount` command? It should be displayed.
  * Or did it just mount one of the 2 disks that have the label `nixos`? I suppose not, because both should boot.
    * If that's the case, can we add a check, or at least `lsblk`/`blkid` output, that shows the ambiguity?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359314
