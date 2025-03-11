From: "rustikus" <rustikus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation.oci-containers.containers: podman rootless not working
Date: Tue, 11 Mar 2025 21:04:11 +0000
Message-ID: <389088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389088
X-GitHub-Login: rustikus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Using podman images as root is working fine but as soon as a define podman.user = "redis" the container does not start anymore. Sorry if I missed something but I did my best to check all relevant documentation.

### Steps to reproduce

 ```nix
 # Use podman as OCI
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    # Required for containers under podman-compose to be able to talk to each other.
    defaultNetwork.settings.dns_enabled = true;
  };

  virtualisation.oci-containers.backend = "podman";

  users.groups.redis = {};
  users.users.redis = {
    isNormalUser = true;
    group = "redis";
    home = "/var/lib/redis";
    linger = true;
    createHome = true;
      subUidRanges = [
        {
          count = 65536;
          startUid = 100000;
        }
      ];
      subGidRanges = [
        {
          count = 65536;
          startGid = 100000;
        }
      ];
  };

  virtualisation.oci-containers.containers = {
    redis = {
      # image = "docker.io/library/redis:latest";
      image = "docker.io/valkey/valkey";
      hostname = "redis";
      ports = ["127.0.0.1:6379:6379"];
      autoStart = true;
      podman = {
        user = "redis";
        # sdnotify = "healthy"; # needs a healthcheck to be set
      };
};
```

### Expected behaviour

The container should work rootless with specified user "redis".

### Screenshots

_No response_

### Relevant log output

```console

cat /etc/systemd/system/podman-redis.service

ExecStart=/nix/store/qm0mid2g4ydqysx3bh7qw2cddm60j86l-unit-script-podman-redis-start/bin/podman-redis-start

sudo redis

XDG_RUNTIME_DIR=/run/user/$(id -u redis)

/nix/store/qm0mid2g4ydqysx3bh7qw2cddm60j86l-unit-script-podman-redis-start/bin/podman-redis-start

WARN[0000] The cgroupv2 manager is set to systemd but there is no systemd user session available
WARN[0000] For using systemd, you may need to log in using a user session
WARN[0000] Alternatively, you can enable lingering with: `loginctl enable-linger 995` (possibly as root)
WARN[0000] Falling back to --cgroup-manager=cgroupfs
Trying to pull docker.io/valkey/valkey:latest...
Getting image source signatures
Copying blob 4f4fb700ef54 done   |
Copying blob c29f5b76f736 done   |
Copying blob e9c0e091ec2b done   |
Copying blob 76d6b73e18e0 done   |
Copying blob f644cba9db5c done   |
Copying blob a0a0665da571 done   |
Copying blob f2bf47372ada done   |
Error: copying system image from manifest list: writing blob: adding layer with blob "sha256:c29f5b76f736a8b555fd191c48d6581bb918bcd605a7cbcc76205dd6acff3260"/""/"sha256:7914c8f600f532b7adbd0b003888e3aa921687d62dbe2f1f829d0ab6234a158a": unpacking failed (error: exit status 1; output: potentially insufficient UIDs or GIDs available in user namespace (requested 0:42 for /etc/gshadow): Check /etc/subuid and /etc/subgid if configured locally and run "podman system migrate": lchown /etc/gshadow: invalid argument)

```

### Additional context

Setting up a container for a simple image like quay.io/podman/hello seems to work but using a more complex container like docker.io/valkey/valkey is not working. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250309.e3e32b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/g4ppspdl4fy7hnp4jgjl4ll03v7i08w3-source`

### Notify maintainers

@Ma27 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389088
