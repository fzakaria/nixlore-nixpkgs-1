From: "shahinism" <shahinism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pre-start Script Fails for OCI Containers with Slash in Image Name
Date: Sun, 03 Mar 2024 15:05:42 +0000
Message-ID: <293033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293033
X-GitHub-Login: shahinism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `pre-start` script generated for OCI containers (using either `podman` or `docker` as the backend) fails when the container image name includes a slash (`/`). Specifically, the issue occurs with the `pre-start` script handling in the `virtualisation.oci-containers.containers` configuration. When configuring a container with an image name that includes a slash, such as `nextcloud/all-in-one:latest`, the pre-start script does not execute as expected, potentially leading to a situation where the image is not properly prepared or cleaned up before starting the container.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure `virtualisation.oci-containers` in your NixOS configuration file (`/etc/nixos/configuration.nix`) with a container that uses an image name containing a slash. For example:

```nix
{ config, pkgs, ... }: {
  virtualisation.oci-containers = {
    # backend = "docker";
    containers = {
      nextcloud = {
        image = "nextcloud/all-in-one:latest";
        autoStart = true;
        volumes = [
          "nextcloud_aio_mastercontainer=/mnt/docker-aio-config"
          "/var/run/docker.sock=/var/run/docker.sock=ro"
        ];
        ports = [ "80:80" "8080:8080" "8443:8443" ];
        extraOptions = [ ];
      };
    };
  };
}

```
2. Apply the configuration and start the container service.
3. Observe the behavior and potential failure of the `pre-start` script due to the slash in the image name.
```
#!/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/bash
set -o errexit
set -o nounset
set -o pipefail

podman rm -f nextcloud || true


rm -f /run/podman-'nextcloud'.ctr-id
```

### Expected behavior
The `pre-start` script should handle image names containing slashes without error, ensuring that any necessary cleanup or preparation tasks are correctly executed regardless of the image name format. Containers should start successfully, with their images being correctly managed by the script.

### Screenshots
N/A

### Additional context
This issue was identified during configuration of the `nextcloud/all-in-one:latest` image in the `virtualisation.oci-containers.containers` setting. A related PR (https://github.com/NixOS/nixpkgs/pull/292552) suggests modifications that might ignore the result of certain commands within the script, potentially leading to false positives where the script appears to succeed even though the image is not correctly handled.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.18, NixOS, 24.05 (Uakari), 24.05.20240228.9099616`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/store/cbbsvzjcqvzlylq9s7p6d2gyxh64q88p-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293033
