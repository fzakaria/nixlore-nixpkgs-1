From: "gesker" <gesker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: excessive log entries if using docker
Date: Tue, 20 Feb 2024 20:34:33 +0000
Message-ID: <290267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290267
X-GitHub-Login: gesker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A significant amount of noise in the logs relating to logs written in containers

### Steps To Reproduce
Steps to reproduce the behavior:
1.Install k3s (1.27)
2. Add **--docker** to *services.k3s.extraFlags*
3. journalctl -u k3s -f

### Expected behavior
Run without "noise" in the log and interact gracefully with docker.


### Screenshots
![k3s_docker](https://github.com/NixOS/nixpkgs/assets/6843294/2617747f-8763-47cc-8041-7a54db7b82b3)


### Additional context
Adding a few entries to the `virtualisation.docker.daemon.settings` seems sufficient to *squelch* some of the messages written to the k3s logs. 

```
virtualisation.docker.daemon.settings = {
        log-driver = "json-file";
        log-opts = {
          "max-size" = "10m";
          "max-file" = "3";
};
```

However, I am uncertain of this approach in eliminating the log noise as perhaps that might hide a different "***real***" issue logged from the same or related k3s sub-systems.

I am also uncertain if the regular logging of the docker daemon will be impacted by [changing the log-driver setting](https://docs.docker.com/engine/reference/commandline/dockerd/#daemon-configuration-file). So far it does not appear to impact the output of logs written to journald; [journald it is the default value](https://search.nixos.org/options?channel=unstable&show=virtualisation.docker.logDriver&from=0&size=50&sort=relevance&type=packages&query=virtualisation.docker) value of [virtualisation.docker.logDriver](https://search.nixos.org/options?channel=unstable&show=virtualisation.docker.logDriver&from=0&size=50&sort=relevance&type=packages&query=virtualisation.docker.logDriver). 

The issue also appears in package k3s_1_28. 

The **[--docker](https://docs.k3s.io/advanced?_highlight=docker#using-docker-as-the-container-runtime)** flag is indicated in the k3s.io documentation as an ***[experimental](https://docs.k3s.io/cli/server#experimental-options)*** option.

This flag is proving to be a very useful k3s configuration option. Hopefully, podman also becomes an option in the future.

### Notify maintainers

@euank @Mic92 @yajo 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.20240218.e0da498`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290267
