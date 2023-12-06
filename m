From: "foreu1" <foreu1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [NixOS 23.11] Podman DNS resolution failure
Date: Wed, 06 Dec 2023 13:56:55 +0000
Message-ID: <272480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272480
X-GitHub-Login: foreu1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upgrading from NixOS 23.05 to 23.11 makes podman not be able to install a project inside a container.

### Steps To Reproduce
1. Setup podman in configuration.nix:
```{
  virtualisation = {
    podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.settings.dns_enabled = true;
    };
  };

environment.systemPackages = with pkgs; [
    podman-compose
  ];
```
2. In a folder, create the following two files:

**Dockerfile** with the following contents:
```
FROM alpine:3.18.4
RUN apk add --no-cache git yarn
RUN git clone https://github.com/seanpmaxwell/express-generator-typescript.git
ENTRYPOINT [ "/bin/sh" ]
```
**docker.compose.yml** with the following contents:
```
services:

  test:
    build:
      context: .
    container_name: test
    tty: true
    stdin_open: true
```
3. In the folder with the two docker files, open a terminal and run `podman-compose up -d`
4. Enter the container with `podman exec -it test sh`
5. In the container `cd` into express-generator-typescript folder and run `yarn install`

After exiting the container, stop it with `podman-compose down` and remove all containers and images from system with `podman system prune --all --force`

### Expected behavior
When running yarn install, the process should finish with success as in NixOS 23.05

### Screenshots
![23 05](https://github.com/NixOS/nixpkgs/assets/152907526/68bba824-97e7-4a1c-a9a8-05c69a5b13e4)
![23 11](https://github.com/NixOS/nixpkgs/assets/152907526/37ad8fef-8e1f-461e-b6f6-4580d282ad46)

### Notify maintainers
@marsam
@adisbladis
@saschagrunert
@vdemeester

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"×86 64-linux"`
- host os: `'Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.1209.93347dc15509`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.1`
- channels(root): `"nixos-23.11"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272480
