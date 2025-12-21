From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling system.etc.overlay = true throws away everything in /etc like /etc/ssh/known_hosts and /etc/shadow. Locking you out
Date: Sun, 21 Dec 2025 03:11:07 +0000
Message-ID: <319524.c3678398988@nixpkgs.nixlore.dev>
In-Reply-To: <319524@nixpkgs.nixlore.dev>
References: <319524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319524#issuecomment-3678398988
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That procedure mostly worked for me, but it requires modifying the upper filesystem while the overlay is mounted in order to clean it up. That is [not recommended](https://docs.kernel.org/filesystems/overlayfs.html#changes-to-underlying-filesystems). I got some strange behavior out of that (e.g. `/etc/systemd/network` exists, but `/etc/systemd` doesn't!) so it's a good idea to mount the overlay somewhere else, sync, unmount, clean up the upper, and _then_ use it for real.

```bash
# Start in a system with system.etc.overlay = false.

# 1. Create the overlay directories.
sudo mkdir --parents --mode=0755 /.rw-etc/upper /.rw-etc/work

# 2. Mount the overlay at a temporary mountpoint.
merged=$(sudo mktemp -d)
sudo mount --type overlay etc-overlay --options nodev,nosuid,relatime,redirect_dir=on,metacopy=on,lowerdir=/run/current-system/etc,upperdir=/.rw-etc/upper,workdir=/.rw-etc/work $merged

# 3. Sync current /etc to new overlay
# (note: doesn't sync any symlinks)
sudo rsync -avP --no-links /etc/ $merged/

# 4. Unmount
sudo umount etc-overlay
sudo rmdir $merged

# 5. Clean up /.rw-etc/upper as desired

# 6. Reboot
nixos-rebuild boot # into new config with system.etc.overlay
reboot
```
