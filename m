From: "mplanchard" <mplanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot run chown in fakeRootCommands in dockerTools.buildLayeredImage: invalid argument
Date: Wed, 20 Dec 2023 18:58:29 +0000
Message-ID: <275705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275705
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm working on upgrading our work repository to 23.11 and am running into an issue building a docker image with `dockerTools.buildLayerdImage`. There derivation is:
```nix
{ pkgs, ... }:

pkgs.dockerTools.buildLayeredImage rec {
  name = "ci-image";
  tag = "latest";
  created = "now";

  # Define which nix packages will be in the container.
  contents = [ pkgs.shadow pkgs.fuse-overlayfs pkgs.nss pkgs.util-linux ];

  # Run fake root commands as though `/` is the root.
  enableFakechroot = true;

  # Set up environment needed for doing nix builds.
  fakeRootCommands = ''
    set -exuo pipefail

    mkdir -p \
      /etc \
      /tmp \
      /src \
      /usr/bin

    ln -s ${pkgs.coreutils.outPath}/bin/env /usr/bin/env

    # Ensure that the standard user-management stuff exists and that a root
    # user is created
    ${pkgs.dockerTools.shadowSetup}

    # For some reason using groupadd doesn't work. It says the group already
    # exists, BUT the group isn't in /etc/group and useradd will fail with
    # a "group does not exist" error. So we just create it manually by updating
    # /etc/group ourselves.
    echo "nixbld:x:999:" > /etc/group
    echo "root:x:0:" >> /etc/group

    chown -R 1001:root /src
    chown -R 1001:root /tmp
    chown -R 1001 /home/ci

    # Add nix build users.
    for n in $(seq 1 10); do
      useradd -c "Nix build user $n" \
        -d /var/empty \
        -g nixbld \
        -G nixbld \
        -M \
        -N \
        -r \
        -s "$(command -v nologin)" \
        "nixbld$n"
    done

    mkdir -p /home

    useradd -c "ci user" \
      --home-dir /home/ci \
      --uid 1001 \
      --groups nixbld,root \
      --create-home \
      ci

    # In case we're running git commands as the CI user, we want to ensure that
    # it's okay for the rpeo to have been checked out as a different user
    cat << EOF > /home/ci/.gitconfig
    [safe]
    directory = /builds/work-org/work-repo
    EOF
  '';

  config = {
    Cmd = [ "/bin/bash" ];
    WorkingDir = "/src";
    Env = libraryEnvVars ++ [
      # This tells web stuff where to find certs
      "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"

      # See https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-1434458847
      "PATH=${pkgs.lib.makeBinPath contents}:/bin:/sbin:/usr/bin:/usr/sbin"
    ];
  };
}
```
This works with nix 22.05, but fails with nix 23.11 with the following error:
```
chown: changing ownership of '/src': Invalid argument
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Using nix 23.11, try to build the above image

### Expected behavior
The image builds and we can set ownership of files in the image

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

@Mic92
@considerate
@agbrooks

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Also, we are running branch: `release-23.11`, commit `750644b56300bfa3312710e47ab087904e0c655b`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275705
