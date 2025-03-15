From: "rustikus" <rustikus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers.containers: podman rootless not working
Date: Sat, 15 Mar 2025 18:10:20 +0000
Message-ID: <389088.c2726903767@nixpkgs.nixlore.dev>
In-Reply-To: <389088@nixpkgs.nixlore.dev>
References: <389088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389088#issuecomment-2726903767
X-GitHub-Login: rustikus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I was able to reproduce the problem in a VM with a minimal configuration.

```nix
# vm.nix
{
  machine = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      minikube
    ];

    # Alias minikube kubectl -- to kubectl
    environment.shellAliases = {
      kubectl = "minikube kubectl --";
    };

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
      autoSubUidGidRange = true;
    };

    users.groups.container = {};
    users.users.container = {
      isNormalUser = true;
      group = "container";
      home = "/var/lib/container";
      linger = true;
      createHome = true;
      autoSubUidGidRange = true;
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
        # Using a public image that doesn't require authentication
      };

      test = {
        image = "quay.io/podman/hello";
        hostname = "hello";
        autoStart = true;
        podman = {
          user = "container";
          # sdnotify = "healthy"; # needs a healthcheck to be set
        };
      };
    };

    # VM-specific settings
    virtualisation = {
      memorySize = 2048; # Amount of RAM for the VM
      cores = 2;         # Number of CPU cores
      diskSize = 8192;   # Disk size in MB
    };

    # Ensure networking works in the VM
    networking.useDHCP = true;

    # Add a default user for testing
    users.users.nixos = {
      isNormalUser = true;
      extraGroups = [ "wheel" ];
      initialPassword = "nixos";
    };

    # Allow sudo without password for easier testing
    security.sudo.wheelNeedsPassword = false;
  };
}
```


Unfortunately the problem still exists but there is a little bit more output. It seems the container is started and immediately shut down.

```log
machine # [   40.280379] systemd[1]: Starting podman-redis.service...
machine # [   40.445855] systemd[854]: Started podman-2370.scope.
machine # [   40.655975] systemd[854]: Started podman-2390.scope.
machine # [   40.702934] podman[2390]: 2025-03-15 18:04:31.721933789 +0000 UTC m=+0.094205270 volume create 521286acdd6cdc59721c54a4ba65783ed00d382a75c4738637d3bdc6a474c1a0
machine # [   40.732391] podman[2390]: 2025-03-15 18:04:31.680258939 +0000 UTC m=+0.052528464 image pull df4420e738b2436116d06bf24236ed2969681ff48fad4222185611fcd51bcc8c docker.io/valkey/valkey
machine # [   40.738436] podman[2390]: 2025-03-15 18:04:31.757759292 +0000 UTC m=+0.130038316 container create fceff2a0983f162648e1e33befcbfc0d3c6c192a5cd44c91cf9b945ef508bdd9 (image=docker.io/valkey/valkey:latest, name=redis, PODMAN_SYSTEMD_UNIT=podman-redis.service)
machine # [   40.832470] systemd[854]: Started libcrun container.
machine # [   40.873709] podman[2390]: 2025-03-15 18:04:31.893060008 +0000 UTC m=+0.265328695 container init fceff2a0983f162648e1e33befcbfc0d3c6c192a5cd44c91cf9b945ef508bdd9 (image=docker.io/valkey/valkey:latest, name=redis, PODMAN_SYSTEMD_UNIT=podman-redis.service)
machine # [   40.896308] podman[2390]: 2025-03-15 18:04:31.915435198 +0000 UTC m=+0.287703047 container start fceff2a0983f162648e1e33befcbfc0d3c6c192a5cd44c91cf9b945ef508bdd9 (image=docker.io/valkey/valkey:latest, name=redis, PODMAN_SYSTEMD_UNIT=podman-redis.service)
machine # [   40.906270] redis[2412]: 1:C 15 Mar 2025 18:04:31.925 # WARNING Memory overcommit must be enabled! Without it, a background save or replication may fail under low memory condition. Being disabled, it can also cause failures without low memory condition, see https://github.com/jemalloc/jemalloc/iss.
machine #
machine # [   40.913757] redis[2412]: 1:C 15 Mar 2025 18:04:31.925 * oO0OoO0OoO0Oo Valkey is starting oO0OoO0OoO0Oo
machine #
machine # [   40.916027] redis[2412]: 1:C 15 Mar 2025 18:04:31.925 * Valkey version=8.0.2, bits=64, commit=00000000, modified=0, pid=1, just started
machine #
machine # [   40.918358] redis[2412]: 1:C 15 Mar 2025 18:04:31.925 # Warning: no config file specified, using the default config. In order to specify a config file use valkey-server /path/to/valkey.conf
machine #
machine # [   40.921319] redis[2412]: 1:M 15 Mar 2025 18:04:31.925 * monotonic clock: POSIX clock_gettime
machine #
machine # [   40.922775] redis[2412]: 1:M 15 Mar 2025 18:04:31.925 * Running mode=standalone, port=6379.
machine #
machine # [   40.925084] redis[2412]: 1:M 15 Mar 2025 18:04:31.926 * Server initialized
machine #
machine # [   40.926471] redis[2412]: 1:M 15 Mar 2025 18:04:31.927 * Ready to accept connections tcp
machine #
machine # [   40.931705] podman-redis-start[2390]: fceff2a0983f162648e1e33befcbfc0d3c6c192a5cd44c91cf9b945ef508bdd9
machine # [   41.122589] systemd[854]: Started podman-2435.scope.
machine # [   41.176109] redis[2412]: 1:signal-handler (1742061872) Received SIGTERM scheduling shutdown...
machine #
machine # [   41.210918] redis[2412]: 1:M 15 Mar 2025 18:04:32.229 * User requested shutdown...
machine #
machine # [   41.212342] redis[2412]: 1:M 15 Mar 2025 18:04:32.229 * Saving the final RDB snapshot before exiting.
machine #
machine # [   41.232980] redis[2412]: 1:M 15 Mar 2025 18:04:32.252 * DB saved on disk
machine #
machine # [   41.234444] redis[2412]: 1:M 15 Mar 2025 18:04:32.252 # Valkey is now ready to exit, bye bye...
machine #
machine # [   41.248087] podman[2435]: 2025-03-15 18:04:32.267054188 +0000 UTC m=+0.182131529 container died fceff2a0983f162648e1e33befcbfc0d3c6c192a5cd44c91cf9b945ef508bdd9 (image=docker.io/valkey/valkey:latest, name=redis, PODMAN_SYSTEMD_UNIT=podman-redis.service)
machine # [   41.476412] podman[2435]: 2025-03-15 18:04:32.495143792 +0000 UTC m=+0.410222250 container remove fceff2a0983f162648e1e33befcbfc0d3c6c192a5cd44c91cf9b945ef508bdd9 (image=docker.io/valkey/valkey:latest, name=redis, PODMAN_SYSTEMD_UNIT=podman-redis.service)
machine # [   41.480560] podman-redis-post-stop[2435]: fceff2a0983f162648e1e33befcbfc0d3c6c192a5cd44c91cf9b945ef508bdd9
machine # [   41.496439] systemd[1]: podman-redis.service: Failed with result 'protocol'.
machine # [   41.500791] systemd[1]: Failed to start podman-redis.service.
machine # [   41.605376] systemd[1]: podman-redis.service: Scheduled restart job, restart counter is at 6.
machine # [   41.609540] systemd[1]: Starting linger-users.service...
machine # [   41.766090] systemd[1]: linger-users.service: Deactivated successfully.
machine # [   41.767978] systemd[1]: Finished linger-users.service.
machine # [   41.769828] systemd[1]: podman-redis.service: Start request repeated too quickly.
machine # [   41.770937] systemd[1]: podman-redis.service: Failed with result 'protocol'.
machine # [   41.772894] systemd[1]: Failed to start podman-redis.service.
```
