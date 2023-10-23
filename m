From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plantuml-server service failing to start
Date: Mon, 23 Oct 2023 09:39:19 +0000
Message-ID: <262893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262893
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

plantuml server fails to start; logs indicate usage error in the command being invoked 

### Steps To Reproduce

```nix
services.plantuml-server.enable = true;
```

Update unstable since.. roughly early last week.  

### Expected behavior
service starts and works as previously

### Screenshots

journalctl -u plantuml-server.service is an endless loop of retries like this (leading times and hostname trimmed)

```console
plantuml-server-start[2295851]: ERROR : Unknown module=[jsp] List available with --list-modules
plantuml-server-start[2295851]: Usage: java -jar $JETTY_HOME/start.jar [options] [properties] [configs]
plantuml-server-start[2295851]:        java -jar $JETTY_HOME/start.jar --help  # for more information
systemd[1]: plantuml-server.service: Main process exited, code=exited, status=247/n/a
systemd[1]: plantuml-server.service: Failed with result 'exit-code'.
systemd[1]: plantuml-server.service: Consumed 1.915s CPU time, no IP traffic.
```

### Additional context

I did notice a jetty upgrade recently, but I thought it was earlier than this - may or may not be related.

### Notify maintainers

@truh 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/4jfc6vrkmq7z5pb651jh5b4kra5f1kwp-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262893
