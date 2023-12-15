From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cope` produces deprecated errors about Perl's `given` and `when` keywords
Date: Fri, 15 Dec 2023 03:18:25 +0000
Message-ID: <274352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274352
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nixos.cope` warns about deprecated in stderr each time a command is run:
```
given is deprecated at /nix/store/khjkvy362w7mfy0x694qwdgpgklgq7zx-perl5.38.2-cope-unstable-2015-01-29/lib/perl5/site_perl/5.38.2/App/Cope/Extra.pm line 140.
when is deprecated at /nix/store/khjkvy362w7mfy0x694qwdgpgklgq7zx-perl5.38.2-cope-unstable-2015-01-29/lib/perl5/site_perl/5.38.2/App/Cope/Extra.pm line 141.
when is deprecated at /nix/store/khjkvy362w7mfy0x694qwdgpgklgq7zx-perl5.38.2-cope-unstable-2015-01-29/lib/perl5/site_perl/5.38.2/App/Cope/Extra.pm line 142.
when is deprecated at /nix/store/khjkvy362w7mfy0x694qwdgpgklgq7zx-perl5.38.2-cope-unstable-2015-01-29/lib/perl5/site_perl/5.38.2/App/Cope/Extra.pm line 143.
given is deprecated at /nix/store/khjkvy362w7mfy0x694qwdgpgklgq7zx-perl5.38.2-cope-unstable-2015-01-29/lib/perl5/site_perl/5.38.2/App/Cope/Extra.pm line 159.
when is deprecated at /nix/store/khjkvy362w7mfy0x694qwdgpgklgq7zx-perl5.38.2-cope-unstable-2015-01-29/lib/perl5/site_perl/5.38.2/App/Cope/Extra.pm line 160.
when is deprecated at /nix/store/khjkvy362w7mfy0x694qwdgpgklgq7zx-perl5.38.2-cope-unstable-2015-01-29/lib/perl5/site_perl/5.38.2/App/Cope/Extra.pm line 161.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `cope` package
2.  run any command cope colorizes such as `ls` or `ping 127.0.0.1`
3. ...

### Expected behavior
Output is colorized with no additional stderr noise

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/4991612/a4f7e22c-e90c-4301-9deb-118d5cc8f827)


### Additional context

This can be workaround by piping stderr to null (i.e. ` ping 127.0.0.1 2>/dev/null`), however this will probably break for commands that produce real errors on stderr.

### Notify maintainers

@SuperSandro

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.6, NixOS, 24.05 (Uakari), 24.05pre558881.a9bf124c46ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(deftdawg): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274352
