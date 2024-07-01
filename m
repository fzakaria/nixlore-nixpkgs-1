From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Updating to current master malformed my nix db
Date: Mon, 01 Jul 2024 13:35:32 +0000
Message-ID: <323811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323811
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I was just trying to update my system with nixos-rebuild switch to the current master. In middle of the update, it started complaining about "database disk image is malformed". Any non-shell-builtin command stopped working. I though everything was lost but when I reboot (to my most recent generation), everything seems to be working. So that's nice.

I don't really have much information but thought that it's worth making a ticket in case there's something obvious that change recently that could have cause it: maybe it needs a second look.

I have
```
  system.st  system.stateVersion = "22.11";
```
in my configuration.nix

### Steps To Reproduce
I'm... not sure. I have some pretty normal NixOS setup and I try to nix-rebuild switch as usual. If there was some recent change to the nix db format or something, maybe that's worth looking into...

I'm trying to update to current master which is 40d68fbf3dc75685e51bb0938af6c09d3dc23e98

### Expected behavior
If something is not compatible, it should at least not corrupt things.

### Screenshots
![344692166-3dc14734-f468-4c6e-8713-10553954e640](https://github.com/NixOS/nixpkgs/assets/893115/91b76f3b-ecaa-4300-80bd-5a2ddb19648b)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
```console
[shana@aya:~/programming/nixpkgs]$ nix-shell -p nix-info --run "nix-info -m"
these 3 paths will be fetched (45.49 MiB download, 191.86 MiB unpacked):
  /nix/store/8rx9i9c5lh5rmz31y6ndh7j3nslnk8cp-gcc-11.3.0
  /nix/store/n95cd4q1dqzdvsiy1hmrkx9shwi3n4sh-gcc-wrapper-11.3.0
  /nix/store/bj5n3k01mq8bysw0rcdm7jxvhc620pd3-stdenv-linux
copying path '/nix/store/8rx9i9c5lh5rmz31y6ndh7j3nslnk8cp-gcc-11.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/n95cd4q1dqzdvsiy1hmrkx9shwi3n4sh-gcc-wrapper-11.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bj5n3k01mq8bysw0rcdm7jxvhc620pd3-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.git.c5abdd30d90d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - channels(shana): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323811
