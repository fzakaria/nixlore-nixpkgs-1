From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Thu, 21 Aug 2025 16:35:41 +0000
Message-ID: <398523.c3211328142@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-3211328142
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some reading through the activation code, and this seems like the culprit:

It reads through all entries in the running system's `/etc/fstab` (which do not have unit files, but are considered units in the running system) and determines that if they have been modified, they should be reloaded.
https://github.com/NixOS/nixpkgs/blob/66cd1c028fbef7dda046948b7eca557f4c7f460e/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs#L1316-L1320

But later, it assumes that all units being reloaded have unit files in the new configuration.
https://github.com/NixOS/nixpkgs/blob/66cd1c028fbef7dda046948b7eca557f4c7f460e/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs#L1735-L1738

Which leads to the exact error message being shown.
https://github.com/NixOS/nixpkgs/blob/66cd1c028fbef7dda046948b7eca557f4c7f460e/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs#L328-L329

This can also be seen in the `dry-activate` output:
```
building the system configuration...
would activate the configuration...
would reload the following units: my-nfs-mount.mount
would start the following units: remote-fs.target
Done. The new configuration is /nix/store/iy91x67yw168zl8rm6qn6rz9bzq3wfra-nixos-system-compooter-25.11.20250704.5c724ed
```
