From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with `security.enableWrappers = false`
Date: Tue, 31 Dec 2024 22:14:44 +0000
Message-ID: <369441.c2566733000@nixpkgs.nixlore.dev>
In-Reply-To: <369441@nixpkgs.nixlore.dev>
References: <369441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369441#issuecomment-2566733000
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libpam` is a popular dependency. You would need to rebuild all reverse dependencies that lead up to `login` (at least `shadow` itself) if the patch to be made conditional.

I see a few options here:
1. you can build `shadow` without `pam` support: untested `shadow = prev.shadow.override { pam = null; }` overlay could do the trick
2. `nixpkgs` could expose a knob for `libpam` to make the patch application optional. That way an overlay with `libpam = prev.libpam.override { withNixosWrapper = false; }`. could do the trick.
3. something else

It feels like none of those would be reasonable for `security.enableWrappers = false;` knob. It could be easier to provide `/run/wrappers/bin/unix_chkpwd` as a symlinks to the binary directly.
