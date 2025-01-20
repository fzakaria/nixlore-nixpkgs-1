From: "NikodemMarek" <NikodemMarek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant: can't use new secrets syntax in other fields than password
Date: Mon, 20 Jan 2025 11:09:26 +0000
Message-ID: <375303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375303
X-GitHub-Login: NikodemMarek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

before [this](https://github.com/NixOS/nixpkgs/commit/f235dda87f8c1efd01fe92eb8e26e9d1f7736eb2) change it was possible to put anything in the file for `networking.wireless.secretsFile`, and use it like this `@secretname@` in any config section

now this syntax changed to `ext:secretname`  
I would like to also use it for `private_key_passwd`, and `identity` fields, but i could not make it work

### Steps to reproduce

create a config like this
'''
wireless.networks."network_name".auth = ''
          key_mgmt=WPA-EAP
          eap=TLS
          identity=ext:identity
          client_cert=/path/to/cert
          private_key=/path/to/key
          private_key_passwd=ext:private_key_password
        '';
'''

try to connect to a network

### Expected behaviour

the secretes should be used correctly

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/375303
