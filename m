From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: systemd-resolved Detected conflict on hostname
Date: Sat, 31 May 2025 22:40:44 +0000
Message-ID: <412777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412777
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After upgrading to 25.05 I repeated get these messages:

```
Jun 01 08:34:18 canidae systemd-resolved[1219]: Detected conflict on canidae5045.local IN A 192.168.2.5
Jun 01 08:34:18 canidae systemd-resolved[1219]: Hostname conflict, changing published hostname from 'canidae5045' to 'canidae5051'.
Jun 01 08:34:18 canidae systemd-resolved[1219]: Detected conflict on canidae5051.local IN A 192.168.2.224
Jun 01 08:34:18 canidae systemd-resolved[1219]: Hostname conflict, changing published hostname from 'canidae5051' to 'canidae5059'.
Jun 01 08:34:18 canidae systemd-resolved[1219]: Detected conflict on canidae5059.local IN A 192.168.2.5
Jun 01 08:34:18 canidae systemd-resolved[1219]: Hostname conflict, changing published hostname from 'canidae5059' to 'canidae5065'.
```

Suspect it is detecting a conflict with itself. Possibly because computer has multiple network connections.  No, if I shutdown the wifi adapter the messages change, but looks like the same conflict:

```
Jun 01 08:39:14 canidae avahi-daemon[1857]: Host name conflict, retrying with canidae-41
Jun 01 08:39:14 canidae avahi-daemon[1857]: Host name conflict, retrying with canidae-42
```

It actually is every noisier now. Because avahi-daemon is Withdrawing and Registering every address. But curious it is now avahi-daemon not systemd-resolved - not sure I understand.

I didn't notice anything like this under 24.11.


### Steps to reproduce

Not sure yet.

### Expected behaviour

No conflict should occur.

### Screenshots

_No response_

### Relevant log output

```console
Jun 01 08:34:18 canidae systemd-resolved[1219]: Detected conflict on canidae5045.local IN A 192.168.2.5
Jun 01 08:34:18 canidae systemd-resolved[1219]: Hostname conflict, changing published hostname from 'canidae5045' to 'canidae5051'.
Jun 01 08:34:18 canidae systemd-resolved[1219]: Detected conflict on canidae5051.local IN A 192.168.2.224
Jun 01 08:34:18 canidae systemd-resolved[1219]: Hostname conflict, changing published hostname from 'canidae5051' to 'canidae5059'.
Jun 01 08:34:18 canidae systemd-resolved[1219]: Detected conflict on canidae5059.local IN A 192.168.2.5
Jun 01 08:34:18 canidae systemd-resolved[1219]: Hostname conflict, changing published hostname from 'canidae5059' to 'canidae5065'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250528.7282cb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(brian): `""`
 - channels(root): `"dnglab, nixos, nixos-unstable"`
 - nixpkgs: `/nix/store/01635adignbizr4nyz5lpawkrxn4n4g8-source`

### Notify maintainers

@flokli @kloenk

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412777
