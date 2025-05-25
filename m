From: "Kromtar" <Kromtar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 25.05 oci-containers.containers: Fails to start containers that use Podman in rootless mode.
Date: Sun, 25 May 2025 17:01:51 +0000
Message-ID: <410857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410857
X-GitHub-Login: Kromtar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Summary:**
Version 25.05 introduces the option `virtualisation.oci-containers.containers.<name>.podman.user`, which allows launching a container using Podman’s rootless mode.

Already discussed in #389088

**Issue:**
SystemD fails to initialize the services managed by these containers when using rootless mode. Checking `journalctl -u podman-test.service` reveals the following error:
```
nixos systemd[1]: Starting podman-test.service...
nixos systemd[1]: podman-test.service: Failed with result 'protocol'.
nixos systemd[1]: Failed to start podman-test.service.
```
**Reproduction:**
On a fresh installation of NixOS 25.05, use:
```
virtualisation.containers.enable = true;
virtualisation.podman.enable = true;

virtualisation.oci-containers.backend = "podman";
virtualisation.oci-containers.containers = {
  test = {
    podman.user = "nix";  #your rootless user name (the user must exist in the system).
    image = "docker.io/hello-world";
    autoStart = true;
  };
};
```
**What I’ve already tried:**
- Creating other users
- Testing different images
- Trying the `linger` and/or `autoSubUidGidRange` options
- Using various settings for `virtualisation.oci-containers.containers.<name>.podman.sdnotify`
- Using Podman's execution parameters: `--user` and/or `--userns`

If you use `podman run` directly to create the container, there are no issues. It seems the problem lies in how systemd starts the service and/or the permissions associated with this process.

**Alternative:**
If you want to declaratively configure options to run containers in rootless mode with Podman, I recommend [quadlet-nix](https://github.com/SEIAROTg/quadlet-nix) as an alternative.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410857
