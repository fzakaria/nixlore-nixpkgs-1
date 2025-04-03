From: "iKramp" <iKramp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gns3-server: gns3 server fails to find qemu binary when running as a service
Date: Thu, 03 Apr 2025 18:13:20 +0000
Message-ID: <395811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395811
X-GitHub-Login: iKramp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I am trying to run both the gns3 gui and server on the same machine. When i try to import a machine that needs qemu, and it shows the "please choose the qemu binary" screen, the select box is unclickable, indicating the server can't find the qemu binary
BUT
this only happens when running gns3 server as a service. When it is installed as a normal package and the option "local server" in gns3 gui is selected, it finds qemu without issues. Sadly i can't use that version because of the ubridge issue (which is supposed to be fixed as of pr #303442, and as i use unstable i'd assume that fix is already in my system, and only affects the service version)

### Steps to reproduce

add this to the nixos configuration:
```nix
services.gns3-server = {
    enable = true;
    ubridge.enable = true;
    dynamips.enable = true;
  };
```
Add gns3-gui and qemu to system packages. Open gns3 gui, connect to remote server (choosing local will try to launch a new, non-service instance of the server) through localhost (default settings), create a blank project, and go to File -> import appliance. Import an appliance that requires qemu. I tried to use https://www.gns3.com/marketplace/appliances/vyos

### Expected behaviour
When presented with the select qemu binary to use, an option is available


### Screenshots

![Image](https://github.com/user-attachments/assets/83a22b65-9937-4f65-97e8-ef982cae2775)
First image shows how it should look, taken in a non-service version of the service. When getting to the screen, it is automatically set after a few seconds (and during that time a popup is visible, saying "waiting for server")

![Image](https://github.com/user-attachments/assets/0393781c-8f22-4a05-abc2-7ee4d7af1c67)
Second image shows the state of the service server. It remains like this forever, with the selection element being uninteractable, and clicking next displays "no compatible qemu binary selected"

### Relevant log output

```console

```

### Additional context

I am using nix flakes for my system, so channels(root) in system metadata should be irrelevant. I updated my lock file just now. This is the nixpkgs input in flake.lock:
```
"nixpkgs": {
      "locked": {
        "lastModified": 1743583204,
        "narHash": "sha256-F7n4+KOIfWrwoQjXrL2wD9RhFYLs2/GGe/MQY1sSdlE=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "2c8d3f48d33929642c1c12cd243df4cc7d2ce434",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    }
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-zen1, NixOS, 25.05 (Warbler), 25.05.20250402.2c8d3f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `""`
 - nixpkgs: `/nix/store/fwhfa9pbx8vdi8nd5pcys665baz6xdxf-source`

### Notify maintainers

@anthonyroussel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395811
