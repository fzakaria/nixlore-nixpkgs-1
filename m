From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix broken tarball URLs
Date: Fri, 29 Nov 2024 17:38:01 +0000
Message-ID: <360157.c2508196866@nixpkgs.nixlore.dev>
In-Reply-To: <360157@nixpkgs.nixlore.dev>
References: <360157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360157#issuecomment-2508196866
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the list of packages in `nixpkgs` that have `mirror://samba/` URLs. They're checked if they current work, unchecked if they don't. I went through the list just now verifying them with `nix-build --check`.

- [x] `rsync.src`
- [ ] `cifs-utils.src`
- [x] `dirdiff.src`
- [x] `ldb.src`
- [x] `nss_wrapper.src`
- [x] `resolv_wrapper.src`
- [x] `rzip.src`
- [x] `socket_wrapper.src`
- [x] `talloc.src`
- [x] `tdb.src`
- [x] `tevent.src`
- [x] `uid_wrapper.src`
- [ ] `samba.src` (which is also `samba4`)

So the only two which need to be changed are `cifs-utils` and `samba` itself.

Rather than adding a mirror, which doesn't appear to mirror the contents, let's just update those two derivations to do `fetchurl` on the working URL.
