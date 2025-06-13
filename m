From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos/Technitium_DNS_Server:_=E2=80=9Caccess_denied=E2=80=9D_at?= =?utf-8?q?_/var/lib/technitium-dns-server?=
Date: Fri, 13 Jun 2025 03:12:56 +0000
Message-ID: <416320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416320
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

the dns server can't write anything to its directory, it looks like the directory is read-only, maybe you should replace the path to the directory? after all, /var/lib is read-only

### Steps to reproduce

just start the dns server

### Expected behaviour

it doesn't work, swears that it can't write anything to /var/lib/technitium-dns-server

### Screenshots

_No response_

### Relevant log output

```console
Jun 13 08:10:46 ramiel-nix technitium-dns-server[13605]: System.UnauthorizedAccessException: Access to the path '/var/lib/technitium-dns-server/blocklists' is denied.
Jun 13 08:10:46 ramiel-nix technitium-dns-server[13605]:  ---> System.IO.IOException: Permission denied
Jun 13 08:10:46 ramiel-nix technitium-dns-server[13605]:    --- End of inner exception stack trace ---
Jun 13 08:10:46 ramiel-nix technitium-dns-server[13605]:    at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode)
Jun 13 08:10:46 ramiel-nix technitium-dns-server[13605]:    at System.IO.Directory.CreateDirectory(String path)
Jun 13 08:10:46 ramiel-nix technitium-dns-server[13605]:    at DnsServerCore.DnsWebService..ctor(String configFolder, Uri updateCheckUri, Uri appStoreUri) in /build/technitium-dns-server-13.6.0/DnsServerCore/DnsWebService.cs:line 141
Jun 13 08:10:46 ramiel-nix technitium-dns-server[13605]:    at DnsServerApp.Program.Main(String[] args) in /build/technitium-dns-server-13.6.0/DnsServerApp/Program.cs:line 62
Jun 13 08:10:46 ramiel-nix technitium-dns-server[13605]: 
Jun 13 08:10:46 ramiel-nix technitium-dns-server[13605]: Technitium DNS Server is stopping...
Jun 13 08:10:46 ramiel-nix technitium-dns-server[13605]: Technitium DNS Server was stopped successfully.
Jun 13 08:10:46 ramiel-nix systemd[1]: technitium-dns-server.service: Deactivated successfully.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.0-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250603.c2a0396`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1zw47fx5h4x65n914j4b9iz0j3v17aw0-source`

### Notify maintainers


@FabianRig
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416320
