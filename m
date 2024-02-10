From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: toybox: fetchurl uses toybox's tar implementation and fails
Date: Sat, 10 Feb 2024 14:28:43 +0000
Message-ID: <287787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287787
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When `toybox` is used as dependency of a package along with `fetchurl`, the package building returns the following error:
```
this derivation will be built:
  /nix/store/446zp6r2imix1qihkk8rdclzahnyx58w-unix-privesc-check-1.4.drv
building '/nix/store/446zp6r2imix1qihkk8rdclzahnyx58w-unix-privesc-check-1.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/1nssihpc7670iz9c5ngw50446w4syvra-unix-privesc-check-1.4.tar.gz
tar: Unknown option 'warning=no-timestamp' (see "tar --help")
do not know how to unpack source archive /nix/store/1nssihpc7670iz9c5ngw50446w4syvra-unix-privesc-check-1.4.tar.gz
error: builder for '/nix/store/446zp6r2imix1qihkk8rdclzahnyx58w-unix-privesc-check-1.4.drv' failed with exit code 1;
       last 4 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/1nssihpc7670iz9c5ngw50446w4syvra-unix-privesc-check-1.4.tar.gz
       > tar: Unknown option 'warning=no-timestamp' (see "tar --help")
       > do not know how to unpack source archive /nix/store/1nssihpc7670iz9c5ngw50446w4syvra-unix-privesc-check-1.4.tar.gz
       For full logs, run 'nix log /nix/store/446zp6r2imix1qihkk8rdclzahnyx58w-unix-privesc-check-1.4.drv'.
```
It seems similar to https://github.com/NixOS/nixpkgs/issues/118651

### Steps To Reproduce
Create the following `package.nix`:
```nix
{ lib
, stdenvNoCC
, fetchurl
, toybox
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "unix-privesc-check";
  version = "1.4";

  src = fetchurl {
    url = "https://pentestmonkey.net/tools/unix-privesc-check/unix-privesc-check-${finalAttrs.version}.tar.gz";
    hash = "sha256-4fhef2n6ut0jdWo9dqDj2GSyHih2O2DOLmGBKQ0cGWk=";
  };

  buildInputs = [ toybox ];

  installPhase = ''
    runHook preInstall
    install -Dm 755 unix-privesc-check $out/bin/unix-privesc-check
    runHook postInstall
  '';

  meta = with lib; {
    description = "Find misconfigurations that could allow local unprivilged users to escalate privileges to other users or to access local apps";
    mainProgram = "unix-privesc-check";
    homepage = "https://pentestmonkey.net/tools/audit/unix-privesc-check";
    maintainers = with maintainers; [ d3vil0p3r ];
    platforms = platforms.unix;
    license = licenses.gpl2Plus;
  };
})
```
and run:
```sh
nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
```
### Expected behavior
Unpacking by tar with no errors.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@hmenke

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 23.11 (Tapir), 23.11.3805.53fbe41cf76b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287787
