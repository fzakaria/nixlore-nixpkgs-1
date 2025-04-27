From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zeronsd: acl permissions, missing mask
Date: Sun, 27 Apr 2025 20:40:00 +0000
Message-ID: <402359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402359
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

```
getfacl: Removing leading '/' from absolute path names
# file: var/lib/zerotier-one/
# owner: root
# group: root
user::rwx
user:zeronsd:--x                #effective:---
group::---
mask::---
other::---
```

### Steps to reproduce

include 
```nix
let
  net = "example"; # use correct values there
  token = "example";
in
{
services.zeronsd = {
    servedNetworks.${net}.settings = {
      token = token;
      domain = "my.home";
      wildcard = true;
    };
  };
}
```

### Expected behaviour

user zeronsd has read permissions for directory

### Screenshots

```
getfacl: Removing leading '/' from absolute path names
# file: var/lib/zerotier-one/
# owner: root
# group: root
user::rwx
user:zeronsd:--x
group::---
mask::--x
other::---
```

where 
```
mask::--x 
```
is what fixes service start

### Relevant log output

```console
Apr 27 23:43:33 hostname systemd[1]: zeronsd-e4da7455b272a29c.service: Scheduled restart job, restart counter is at 52.
Apr 27 23:43:33 hostname systemd[1]: Started ZeroTier DNS server for Network e4da7455b272a29c.
Apr 27 23:43:33 hostname zeronsd[2132]: Error: Permission denied (os error 13)
Apr 27 23:43:33 hostname systemd[1]: zeronsd-e4da7455b272a29c.service: Main process exited, code=exited, status=1/FAILURE
Apr 27 23:43:33 hostname systemd[1]: zeronsd-e4da7455b272a29c.service: Failed with result 'exit-code'.
```

### Additional context

I might be wrong but experimenting with the configuration the only fix was to add the mask. I also have a PR for review, https://github.com/NixOS/nixpkgs/pull/391231 but it needs extra eyes since I do not have systemdfoo abilities

### System metadata

- system: `"aarch64-linux"`
 - host os: `Linux 6.12.12-asahi, NixOS, 25.05 (Warbler), 25.05pre785333.ebe4301cbd8f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/4ad66jb1mhrdd35hh6zh0i21fz4qrh3b-1mljq9q15x9asw7ywy8dmqixkcibv4b5-sour
ce`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/402359
