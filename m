From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jupyterhub: Missing admin dashboard
Date: Tue, 29 Apr 2025 20:44:44 +0000
Message-ID: <402902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402902
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The jupyterhub package does not include the build of the admin dashboard (the NPM project in the `jsx` directory). This doesn't break the package nor normal usage but means the admin page in the hub is blank, with an error in the console when it tries to fetch `admin-react.js`.

### Steps to reproduce

1. Setup/Start a JupyterHub
2. Create & Access the hub as an admin user
3. Open the Admin tab in the bar
4. Observe a blank page

### Expected behaviour

The admin interface or an appropiate error, like "admin interface not included",

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

The admin package can be built independently of the main package, below is a derivation for a static build of the dashboard:
```nix
{
  jupyterhub,
  buildNpmPackage,
  lib,
  ...
}:
buildNpmPackage {
  pname = "jupyterhub-admin-react";
  version = jupyterhub.version;

  src = jupyterhub.src + "/jsx";
  patches = [ <insert patch> ];
  npmDepsHash = "<insert hash>";

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp ../share/jupyterhub/static/js/admin-react.js* $out
    runHook postInstall
  '';
}
```
It should be noted that a build based on the stable version requires a patched lockfile. This can be resolved with `npm-lockfile-fix`.

The hash and patch were left as placeholders here. I have successfully tested above with NixOS stable and an override for the jupyterhub package.

A possible fix would be to build the admin frontend as another derivation and include the output into `share/jupyterhub/static/js` as part of the install or patch phase.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.22, NixOS, 24.11 (Vicuna), 24.11.20250427.26245db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(cobalt): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/97hykhxj3miqqhfnf55b1rphiwcpxlcr-source`

### Notify maintainers

Team jupyter: @GaetanLepage / @natsukium / @thomasjm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402902
