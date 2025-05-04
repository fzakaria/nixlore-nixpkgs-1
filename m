From: "richardtjornhammar" <richardtjornhammar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjdk11: missing OpenGL libraries, required by certain libraries
Date: Sun, 04 May 2025 20:50:54 +0000
Message-ID: <404207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404207
X-GitHub-Login: richardtjornhammar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

openJDK11 has missing generic openGL linked in and Java programs like SEAMCAT could not draw 3D surfaces

I resolved it by building a different nix shell with these additions:

pkgs.mkShell {
  buildInputs = with pkgs; [
    openjdk11
    libGL
    mesa
    xorg.libX11
  ];

shellHook = ''
    export LD_LIBRARY_PATH=${pkgs.libGL}/lib:\
${pkgs.mesa}/lib:$LD_LIBRARY_PATH
  '';

and now everything works.

### Steps to reproduce

$ nix-shell -p openjdk11

Then

$ java -jar SEAMCAT-5.5.0-OFFICIAL.jar

Then define an antenna emission pattern and try to draw the 3D surface

### Expected behaviour

That openJDK11 would have generic openGL support

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 24.11 (Vicuna), 24.11.713790.2b4230bf03de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(richardt): `""`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/home/richardt/.nix-defexpr/channels/nixpkgs`



### Notify maintainers

@NixOS/java 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404207
