From: "anotherhadi" <anotherhadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.glance: "Server Stats" module is broken
Date: Wed, 19 Mar 2025 16:26:53 +0000
Message-ID: <391310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391310
X-GitHub-Login: anotherhadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

We can't use the module "Server Stats" with the service provided. (https://github.com/glanceapp/glance/blob/main/docs/configuration.md#server-stats)
`WARN Getting system info: getting host info: open /proc/stat: no such file or directory`
Don't know if this is due to the service hardening.

### Steps to reproduce

Use:
```nix
{
    services.glance = {
      enable = true;
      settings = {
        pages = [{
          columns = [
            {
              size = "full";
              widgets = [
                {
                  type = "server-stats";
                  servers = [{
                    type = "local";
                    name = "Jack";
                  }];
                }
          ];
          name = "Home";
        }];
        server = { port = 5678; };
      };
    };
}
```

Then go to the dashboard

### Expected behaviour

Get the stats in the dashboard

### Screenshots

_No response_

### Relevant log output

```console
● glance.service - Glance feed dashboard server
     Loaded: loaded (/etc/systemd/system/glance.service; enabled; preset: ignored)
     Active: active (running) since Wed 2025-03-19 16:35:16 CET; 44min ago
 Invocation: cbd9362ea23e4ec798ad0c3da59243d7
   Main PID: 67243 (glance)
         IP: 97.4K in, 59.5K out
         IO: 0B read, 0B written
      Tasks: 18 (limit: 37640)
     Memory: 9.3M (peak: 12.8M)
        CPU: 217ms
     CGroup: /system.slice/glance.service
             └─67243 /nix/store/hxv9in44kx5wcil2m848f6nhzp0h9gc1-glance-0.7.3/bin/glance --config /nix/store/id4076iqshqii6k2fpd9jccaljf5xlly-glance.yaml
mars 19 16:35:16 jack systemd[1]: Started Glance feed dashboard server.
mars 19 16:35:16 jack glance[67243]: 2025/03/19 16:35:16 Starting server on 127.0.0.1:5678 (base-url: "", assets-path: "")
mars 19 16:35:19 jack glance[67243]: 2025/03/19 16:35:19 WARN Getting system info: getting host info: open /proc/stat: no such file or directory
mars 19 16:35:19 jack glance[67243]: 2025/03/19 16:35:19 WARN Getting system info: getting core count: open /proc/stat: no such file or directory
mars 19 16:35:19 jack glance[67243]: 2025/03/19 16:35:19 WARN Getting system info: getting filesystems: open /proc/filesystems: no such file or directory
mars 19 17:17:26 jack glance[67243]: 2025/03/19 17:17:26 WARN Getting system info: getting host info: open /proc/stat: no such file or directory
mars 19 17:17:26 jack glance[67243]: 2025/03/19 17:17:26 WARN Getting system info: getting core count: open /proc/stat: no such file or directory
mars 19 17:17:26 jack glance[67243]: 2025/03/19 17:17:26 WARN Getting system info: getting filesystems: open /proc/filesystems: no such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250315.c80f6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source`

### Notify maintainers

@drupol 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391310
