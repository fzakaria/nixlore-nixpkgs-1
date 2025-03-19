From: "jpcregan" <jpcregan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: Duplicate icon in plasma with URL Handler tag if .local/share/plasma-systemmonitor/overview.page exists.
Date: Wed, 19 Mar 2025 18:07:26 +0000
Message-ID: <391341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391341
X-GitHub-Login: jpcregan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Heyo,

Still new to NixOS, liking it so far but a bug has appeared that I cannot seem to find a fix so I tried to investigate it myself.

I've a basic setup with plasma6 using vscode for development. Everything works as expected but sometimes VS Code opens outside the pin in the task bar, and it's related to the URL handler desktop shortcut.

I tried reproducing steps to see what triggered it, but after about a week or so (and a couple reinstalls to test) I then decided to bisect my home directory to find the file.

If .local/share/plasma-systemmonitor/overview.page does not exist, then everything works as expected. As soon as that file exists, even if it's blank, the problem occurs.

I'm well versed with Linux but have zero clue on where to investigate from here, hence the bug report. It still baffles me how a seemingly unrelated package config file existing can affect the behaviour of plasma opening an entirely different program.

Any help is appreciated.

Regards,
Jordan

### Steps to reproduce

1. Install vscode, pin to task bar.
2. Create .local/share/plasma-systemmonitor/overview.page (I assume it's created by system monitor automatically)
3. Log out and relogin. (This can take several trys)
4. Open vscode 
### Expected behaviour

.local/share/plasma-systemmonitor/overview.page existing should have no effect on other programs

### Screenshots

Behaviour without overview.page
![Image](https://github.com/user-attachments/assets/2bd6a74e-500b-48f0-9461-78f962027e3a)
As soon as created
![Image](https://github.com/user-attachments/assets/dd41f115-550d-4964-b8da-a630e3d3bebd)


### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.715729.a1185f4064c1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

vscode
@eadwu 
@Synthetica9 
@bobby285271 
@JohnRTitor 
@JeffLabonte

plasma
@ilya-fedin 
@K900 
@LunNova 
@mjm 
@NickCao 
@SuperSandro2000 
@ttuegel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391341
