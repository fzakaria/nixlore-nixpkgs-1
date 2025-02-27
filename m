From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: listenOptions doesn't take effec
Date: Thu, 27 Feb 2025 19:58:22 +0000
Message-ID: <383904.c2688986040@nixpkgs.nixlore.dev>
In-Reply-To: <383904@nixpkgs.nixlore.dev>
References: <383904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383904#issuecomment-2688986040
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
⭐ ℹ️ [activate] [INFO] Activation succeeded!
⭐ ℹ️ [activate] [INFO] Magic rollback is enabled, setting up confirmation hook...
👀 ℹ️ [wait] [INFO] Found canary file, done waiting!
⭐ ℹ️ [activate] [INFO] Waiting for confirmation event...
🚀 ℹ️ [deploy] [INFO] Success activating, attempting to confirm activation
🚀 ℹ️ [deploy] [INFO] Deployment confirmed.
build-queue-py3.11
[elikoga@hpLaptop:~/Dev/elikoga-nixos]$ nc -v 127.0.0.1 2375
nc: connect to 127.0.0.1 port 2375 (tcp) failed: Connection refused
build-queue-py3.11
[elikoga@hpLaptop:~/Dev/elikoga-nixos]$ docker ps
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
build-queue-py3.11
[elikoga@hpLaptop:~/Dev/elikoga-nixos]$ nc -v 127.0.0.1 2375
nc: connect to 127.0.0.1 port 2375 (tcp) failed: Connection refused
build-queue-py3.11
[elikoga@hpLaptop:~/Dev/elikoga-nixos]$ systemctl status docker.s
docker.service  docker.socket   
build-queue-py3.11
[elikoga@hpLaptop:~/Dev/elikoga-nixos]$ systemctl status docker.socket 
● docker.socket - Docker Socket for the API
     Loaded: loaded (/etc/systemd/system/docker.socket; enabled; preset: ignored)
    Drop-In: /nix/store/26g77h40kn2k68zndpdc8s870bfp3lvr-system-units/docker.socket.d
             └─overrides.conf
     Active: active (running) since Thu 2025-02-27 14:25:39 CET; 6h ago
 Invocation: 1280eea1f6464eea845c4afdda205229
   Triggers: ● docker.service
     Listen: /run/docker.sock (Stream)
             /run/docker.sock (Stream)
             0.0.0.0:2375 (Stream)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 0 (limit: 37614)
     Memory: 0B (peak: 256K)
        CPU: 1ms
     CGroup: /system.slice/docker.socket

Feb 27 14:25:39 hpLaptop systemd[1]: Starting Docker Socket for the API...
Feb 27 14:25:39 hpLaptop systemd[1]: Listening on Docker Socket for the API.
Feb 27 20:56:59 hpLaptop systemd[1]: docker.socket: Socket unit configuration has changed while unit has been running, and some socket file descriptors have not been opened yet. The so>
build-queue-py3.11
[elikoga@hpLaptop:~/Dev/elikoga-nixos]$ systemctl restart docker.socket 
build-queue-py3.11
[elikoga@hpLaptop:~/Dev/elikoga-nixos]$ systemctl status docker.socket 
● docker.socket - Docker Socket for the API
     Loaded: loaded (/etc/systemd/system/docker.socket; enabled; preset: ignored)
    Drop-In: /nix/store/26g77h40kn2k68zndpdc8s870bfp3lvr-system-units/docker.socket.d
             └─overrides.conf
     Active: active (listening) since Thu 2025-02-27 20:57:51 CET; 1s ago
 Invocation: a055530a7b82456a8dece56848c0c3a8
   Triggers: ● docker.service
     Listen: /run/docker.sock (Stream)
             /run/docker.sock (Stream)
             0.0.0.0:2375 (Stream)
         IP: 0B in, 0B out
         IO: 4K read, 0B written
      Tasks: 0 (limit: 37614)
     Memory: 4K (peak: 272K)
        CPU: 1ms
     CGroup: /system.slice/docker.socket

Feb 27 20:57:51 hpLaptop systemd[1]: Starting Docker Socket for the API...
Feb 27 20:57:51 hpLaptop systemd[1]: Listening on Docker Socket for the API.
build-queue-py3.11
[elikoga@hpLaptop:~/Dev/elikoga-nixos]$ nc -v 127.0.0.1 2375
Connection to 127.0.0.1 2375 port [tcp/docker] succeeded!
^C
build-queue-py3.11
[elikoga@hpLaptop:~/Dev/elikoga-nixos]$ 
```

Works for me
