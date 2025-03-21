From: "JackTheMico" <JackTheMico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: ModuleNotFoundError: No module named 'nacl' when using keepassxc userscript
Date: Fri, 21 Mar 2025 09:56:09 +0000
Message-ID: <391793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391793
X-GitHub-Login: JackTheMico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Hi guys, I met the error when I was trying to use the [keepassxc userscript](https://github.com/ususdei/qute-keepassxc)
I used a walk-around that given by Deepseek which is able to add the missing pynacl package:
```nix
    qutebrowser = prev.qutebrowser.overrideAttrs (oldAttrs: {
      postFixup =
        (oldAttrs.postFixup or "")
        + ''
          wrapProgram $out/bin/qutebrowser \
            --set PYTHONPATH "${final.python312.withPackages (ps: [ps.pynacl])}/lib/python3.12/site-packages"
        '';
    });
```

### Steps to reproduce

1. Install the 3.4.0 qutebrowser
2. Install keepassxc and enable the browser integration.
3. add keepassxc userscript and its keybinds.
4. Try to trigger the userscript to auto-fill credentials.

### Expected behaviour

add the missing pynacl package to qutebrower pythonPath.

### Screenshots

![Image](https://github.com/user-attachments/assets/c4258573-be50-4810-b5b2-d43eb6124923)
![Image](https://github.com/user-attachments/assets/1231f3fb-ca34-44ce-b5e7-22833e64ca84)

### Relevant log output

```console

```

### Additional context

This is my qutebrowser info: https://bpa.st/2P3A

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.20250318.da04445`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/s3bhg6p26cqi1hm2lamjjdwaiq49g2hn-source`



### Notify maintainers

@jagajaga 
@rnhmjoj 
@ebzzry 
@dotlambda 
@nrdxp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391793
