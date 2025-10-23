From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling system.etc.overlay = true throws away everything in /etc like /etc/ssh/known_hosts and /etc/shadow. Locking you out
Date: Thu, 23 Oct 2025 23:04:08 +0000
Message-ID: <319524.c3439628129@nixpkgs.nixlore.dev>
In-Reply-To: <319524@nixpkgs.nixlore.dev>
References: <319524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319524#issuecomment-3439628129
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround is:
```sh
# 1. Check what symlinks you currently have in /etc that do not point into the /nix/store
sudo fd --list-details --type symlink . /etc/ | rg -v /etc/static
# 2. Sync all files that are not symlinks, so that we don't move old /nix/store links into the permanent override
#    In particular you do not want to sync /etc/static, because that points into the /nix/store
sudo rsync -avP --no-links /etc/ /.rw-etc/upper/
# 3. Sync the symlinks you found in step 1, above
sudo rsync -avP /etc/localtime /etc/mtab /etc/nixos /.rw-etc/upper/
# 4. Reboot
# 5. Identify files that are needlessly part of the permanent override
sudo diff -urs /.rw-etc/upper/ /run/current-system/etc/ | rg "are identical"
sudo fd --type empty . /.rw-etc/upper/
```
