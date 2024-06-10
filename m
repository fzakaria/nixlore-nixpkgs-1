From: "andresgongora" <andresgongora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ddclient: create RunTime directory during install
Date: Mon, 10 Jun 2024 18:09:01 +0000
Message-ID: <318869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318869
X-GitHub-Login: andresgongora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**ddclient** (`services.ddclient`) failed to find its configuration file. As reported in #149519 , this file is expected to be `/run/ddclient/ddclient.conf`. From that same issue report, a fix emerged to install the file in place using the service's `ExecStartPre`. However, this later command fails on my machine because the run time directory `/run/ddclient` does not exist.

Running the preinstall script manually leads to:
```
$ /nix/store/m7g1lz2xgjhv3x0wvgdqgi971zpskabd-ddclient-prestart
install: cannot create regular file '/run/ddclient/ddclient.conf': No such file or directory
```

I'm unsure if this change makes the situation worse by hiding an underlying problem away. I would have expected the run time directory to be created in some other manner or fashion, especially since `ddclient` is being used by more users. This is my very first PR to NixOS, kindly let me know if I should better covert it into issue, instead.

## Description of changes

Append `-D` to `install` to create leading path to files. This solves issues on instances where the configuration file can not be emplaced under `/run/ddclient/ddclient.conf` because the directory `/run/ddclient/` does not exist.

## Things done

- Built on platform(s)
  - [X] x86_64-linux
- notes: service activated without restarting/rebooting after install.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/318869
base-commit: 3bcedce9f4de37570242faf16e1e143583407eab
