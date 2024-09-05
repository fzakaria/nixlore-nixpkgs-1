From: "waldman" <waldman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nsswitch.nix breaks internal DNS resolution for OpenVPN3
Date: Thu, 05 Sep 2024 16:14:00 +0000
Message-ID: <339836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339836
X-GitHub-Login: waldman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In order for internal DNS resolution to work when using OpenVPN3 the nsswitch.conf `hosts` section should be as following:

```
hosts:     mymachines dns resolve files myhostname
```

Because `nsswitch.nix`:
```
Note that "files" is always prepended, and "dns" and "myhostname" are always appended.
```

This is impossible to achieve by using nscd configurations nor using any other NixOS method (that I'm aware of).

Right now I'm just mounting the `/nix/store` read-write and fixing it by hand after every nix-rebuild run... 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install OpenVPN3
2. Connect to a network that does have an internal resource with an existing internal DNS record.
3. Do a `nslookup` on this resource - **it will work**, `nslookup` goes straight to `resolv.conf`.
4. Try to connect to this resource using a browser, or try to ping the resource - **it will NOT work** and will fail with a DNS resolution error.

### Expected behavior

DNS resolution to "just work" for OpenVPN3 internal resources.

### Notify maintainers

@Stunkymonkey 
@jfly

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/bc0as359y5y067dfp7afrq1f011m9ny3-stdenv-linux
copying path '/nix/store/bc0as359y5y067dfp7afrq1f011m9ny3-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.05 (Uakari), 24.05.4396.ae2fc9e0e42c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

### Note

I'm available for helping testing fixes as I understand that not everyone has this use case! =)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339836
