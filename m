From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc-overlay: make the etc overlay compatible with nixos-enter and nixos-install
Date: Thu, 12 Dec 2024 07:32:33 +0000
Message-ID: <364239.c2538020211@nixpkgs.nixlore.dev>
In-Reply-To: <364239@nixpkgs.nixlore.dev>
References: <364239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364239#issuecomment-2538020211
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The temporary mountpoint is removed after it's moved to `/etc`, and metadata is mounted in `/run`, but there seems to be two different metadata mountpoints. `/run/etc-metadata` is mounted in initrd and `/tmp/nixos-etc-metadata.XXXXXXXXX` in activation script (it seems at least one old version sticks around after rebuild) but I guess this can be cleaned up in a separate PR? 🙃

```
❯ mount | grep etc-metadata
/nix/store/5ffk5rlb5x4m5blnq8b5sska3c5qdjsm-etc-metadata.erofs on /run/etc-metadata type erofs (ro,relatime,user_xattr,acl,cache_strategy=readaround)
/nix/store/zcsbh0zimdxrbfxbr5b35a1jnggqgb5l-etc-metadata.erofs on /tmp/nixos-etc-metadata.Q4ITkDq5QS type erofs (ro,relatime,user_xattr,acl,cache_strategy=readaround)
overlay on /etc type overlay (ro,relatime,lowerdir=/tmp/nixos-etc-metadata.Q4ITkDq5QS::/nix/store/sxjzfbwswzad80254a5ayn0srq51jd1d-etc-lowerdir,redirect_dir=on,metacopy=on)

❯ ls -d /tmp/nixos-etc-metadata*
/tmp/nixos-etc-metadata.oDlDEOAVB7  /tmp/nixos-etc-metadata.Q4ITkDq5QS
```
