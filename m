From: "ret2pop" <ret2pop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: murmur: Not creating startup files correctly
Date: Thu, 13 Mar 2025 18:32:31 +0000
Message-ID: <389590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389590
X-GitHub-Login: ret2pop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The murmur service will fail if you do not explicitly create the db file. Additionally after you create the db file the PID file is never created and will cause the service to fail to start. Even if you create the PID file, the run directory will be overwritten and it will still claim to not be able to read this file.

### Steps to reproduce

Install murmur service with the following config:
  { lib, config, ... }:
  {
    services.murmur = {
      enable = true;
      logFile = "/var/log/murmur.log";
      openFirewall = true;
      hostName = "example.com";
      welcometext = "example";
      registerName = "example";
      registerHostname = "example.com";
    };
  }


### Expected behaviour

Should not fail to start

### Screenshots

_No response_

### Relevant log output

```console
Mar 13 11:26:29 spontaneity systemd[1]: murmur.service: Scheduled restart job, restart counter is at 2.
Mar 13 11:26:29 spontaneity systemd[1]: Starting Murmur Chat Service...
Mar 13 11:26:29 spontaneity systemd[1]: murmur.service: Can't open PID file /run/murmur/murmurd.pid (yet?) after start: No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.74, NixOS, 24.11 (Vicuna), 24.11.20250228.b27ba4e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/5k90vvmnhiyjfyz2fq2qcznb2l13c8x8-source`


### Notify maintainers

@felixzieger @Lilacious 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/389590
