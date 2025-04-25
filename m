From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/onlyoffice: web access leads to welcome 404
Date: Fri, 25 Apr 2025 09:41:14 +0000
Message-ID: <401690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401690
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

OpenOffice is installed simply with:

```
    services.onlyoffice = {
      enable = true;
      hostname = "office.cynerd.cz";
    };
```



### Steps to reproduce

Just a simple installation. The only addition I have in nginx is the setup of SSL:
```
        "office.cynerd.cz" = {
          forceSSL = true;
          useACMEHost = "cynerd.cz";
        };
```

### Expected behaviour

The access of onlyoffice and not nginx's html directory

### Screenshots

_No response_

### Relevant log output

```console
The log from nginx:

Apr 25 11:31:16 lipwig nginx[3402044]: 2025/04/25 11:31:16 [error] 3402044#3402044: *1071 "/nix/store/hdzj6v664c2z4xjislk3fpv4k2fbvfv5-nginx-1.26.3/html/welcome/index.html" is not found (2: No such file or directory), client: 109.183.157.101, server: office.cynerd.cz, request: "GET /welcome/ HTTP/2.0", host: "office.cynerd.cz"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250413.18dd725`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/xq5a7r968cjr705jvsdb9kryhwax437q-nixos-22.05.1302.dbb62c34bbb/nixos`


### Notify maintainers

@BonusPlay @xdbr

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401690
