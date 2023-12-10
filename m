From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB scanner does not work because SANE tries to write to lock file in /nix/store
Date: Sun, 10 Dec 2023 06:31:33 +0000
Message-ID: <273280.c1848873028@nixpkgs.nixlore.dev>
In-Reply-To: <273280@nixpkgs.nixlore.dev>
References: <273280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-1848873028
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the nix build sets `localstatedir` to a store path.

Fixing it via:

```
  configureFlags = [
    "--localstatedir=/var" # `sane-backends` puts e.g. lock files in here, must not be in /nix/store
  ]
```

Other nixpkgs packages also set `"--localstatedir=/var"`.

---

Maybe nixpkgs should do this automatically for all `autoconf` packages?

https://www.gnu.org/prep/standards/html_node/Directory-Variables.html

> `localstatedir`
> The directory for installing data files which the programs modify while they run
> `$(localstatedir)` should normally be `/usr/local/var`, but write it as `$(prefix)/var`.

Probably `$(prefix)/var` is what puts the nix store path in.

---

However, trying the workaround fails the build at step:

```
/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash /build/sane-backends-1.2.1/install-sh -d -m 775 /var/lock
mkdir: cannot create directory '/var': Permission denied
mkdir: cannot create directory '/var': Permission denied
```
