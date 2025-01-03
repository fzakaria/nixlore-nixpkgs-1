From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with `security.enableWrappers = false`
Date: Fri, 03 Jan 2025 03:29:32 +0000
Message-ID: <369441.c2568650594@nixpkgs.nixlore.dev>
In-Reply-To: <369441@nixpkgs.nixlore.dev>
References: <369441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369441#issuecomment-2568650594
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `libpam` is a popular dependency. You would need to rebuild all reverse dependencies that lead up to `login` (at least `shadow` itself) if the patch to be made conditional.

Yeah, this is why I went back to `security.enableWrappers = true`.

> I see a few options here:
> 
> 1. you can build `shadow` without `pam` support: untested `shadow = prev.shadow.override { pam = null; }` overlay could do the trick

I was hesitant to do this because a PAM-less system seemed like it might be even less supported.

> 2. `nixpkgs` could expose a knob for `libpam` to make the patch application optional. That way an overlay with `libpam = prev.libpam.override { withNixosWrapper = false; }`. could do the trick.

This solution would require a similar knob for every package that provides a SUID-wrapped binary. A couple of them already do this, presumably to support building outside NixOS, but most do not. I'm not very familiar with how the modules and packages are allowed to interact with each other, but I'm guessing there's no way to check `security.enableWrappers` in the package, so the user would need to set all of these knobs manually?

> 3. something else
> 
> 
> It feels like none of those would be reasonable for `security.enableWrappers = false;` knob. It could be easier to provide `/run/wrappers/bin/unix_chkpwd` as a symlinks to the binary directly.

Yes, this certainly seems like a simpler solution. If all of the wrapped binaries were otherwise in `$PATH`, we could symlink `/run/wrappers/bin` to `/run/current-system/sw/bin` and ignore `security.wrappers`. But this is not the case (e.g. `dbus-daemon-launch-helper`), so each item in `security.wrappers` needs its own symlink.

And then it doesn't solve my original motivation for turning off the wrappers, which was removing FUSE from the system closure. I'd still need something like my current hack, which is:

```nix
security.wrappers = {
  fusermount.source = lib.mkForce "${pkgs.coreutils}/bin/false";
  fusermount3.source = lib.mkForce "${pkgs.coreutils}/bin/false";
};
```

Maybe it's worth doing anyway? Or maybe `security.enableWrappers = false` is just expected to break things except in narrow use cases (e.g. containers)?
