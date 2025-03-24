From: "hexedsilicon" <hexedsilicon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evremap: input validation excludes valid options
Date: Mon, 24 Mar 2025 23:24:24 +0000
Message-ID: <392906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392906
X-GitHub-Login: hexedsilicon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

evremap can remap other things besides just `KEYS`. However the [input validation](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/services/misc/evremap.nix#L11) only searches for KEY when there are other devices that can be remapped.

### Steps to reproduce

`evremap list-keys|grep BTN`

or if you want to see what your input device is
`sudo evremap list-devices`  (find your mouse)
`sudo evremap debug-events --device-name "Logitech G###"`
click your buttons in the term and see that they start with BTN

```
services.evremap = {
    enable = true;
    settings = { 
      device_name = "Logitech G###";
      remap = [
        {
          input = [
            "BTN_SIDE"
          ];
          output = [
            "BTN_LEFT"
          ];
        }   
      ];  
    };  
  };  
```



### Expected behaviour

evremap should be able to remap BTN as well

### Screenshots

_No response_

### Relevant log output

```console
` error: A definition for option `services.evremap.settings.remap."[definition 1-entry 1]".input."[definition 1-entry 1]"' is not of type `key ID prefixed with KEY_'. Definition values:
       - In `/nix/store/89khlgjbq9jjmlpiypwgf5h56dd3dzl9-source/hosts/myhost/configuration.nix': "BTN_SIDE"`
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.15-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20250226.f44bd8c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.05"`
 - channels(myuser): `"home-manager-23.11.tar.gz"`
 - nixpkgs: `/nix/store/fy7zcm8ya6p215wvrlqrl8022da6asn0-source`

### Notify maintainers


@pluiedev 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392906
