From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] globalprotect-openconnect: add core logic and packages for 2.x releases
Date: Mon, 07 Oct 2024 06:10:37 +0000
Message-ID: <316526.c2395987924@nixpkgs.nixlore.dev>
In-Reply-To: <316526@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526#issuecomment-2395987924
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Binary-Eater sorry, I should have provided more info, was caught by surprise by this change and spent most of my Sunday trying to get it back to a working state as I need it for work.

The new `gpclient-v2.3.7` fails to launch in gui-mode, it seems wrongly patched?

```console
$ gpclient launch-gui                                                                                       
[2024-10-07T05:59:37Z INFO  gpclient::cli] gpclient started: 2.3.7 (2024-10-05)
[2024-10-07T05:59:37Z INFO  gpclient::launch_gui] Log file: /home/gvolpe/.local/share/gpclient/gpclient.log
[2024-10-07T05:59:37Z INFO  gpclient::launch_gui] Service exited with status: exit status: 127
```

The log shows the following error:

```console
Error accessing /usr/bin/gpservice: No such file or directory
```

---

EDIT: Nevermind, I missed this bit on the PR description

> The GUI of GlobalProtect-openconnect is unfree software, while the CLI is
licensed as GPLv3-only. This packaging work focuses on the CLI, and
components required for the CLI.

---

And trying to connect with the CLI directly seems to get stuck in a loop:

```console
$ gpclient connect $work-server.com
[2024-10-07T06:03:59Z INFO  gpauth::auth_window] Loaded uri: https://i**********m/app/panw_globalprotect/...OOD697/sso/saml?SAMLRequest=l**********%3D&RelayState=6**********x
[2024-10-07T06:03:59Z INFO  gpauth::auth_window] No response found in main resource
[2024-10-07T06:03:59Z INFO  gpauth::auth_window] Got invalid auth data, retrying...
[2024-10-07T06:03:59Z INFO  gpapi::portal::prelogin] Portal prelogin with user_agent: PAN GlobalProtect
[2024-10-07T06:03:59Z INFO  gpauth::auth_window] Injected loading element successfully
[2024-10-07T06:03:59Z INFO  gpapi::portal::prelogin] Perform prelogin, user_agent: PAN GlobalProtect
[2024-10-07T06:03:59Z INFO  gpauth::auth_window] Load the SAML request as URI...
[2024-10-07T06:03:59Z WARN  gpauth::auth_window] Failed to load uri: https://i**********m/app/panw_globalprotect/...OOD697/sso/saml?SAMLRequest=l**********%3D&RelayState=8**********x with error: TLS/SSL support not available; install glib-networking
[2024-10-07T06:03:59Z INFO  gpauth::auth_window] Loaded uri: https://i**********m/app/panw_globalprotect/...OOD697/sso/saml?SAMLRequest=l**********%3D&RelayState=8**********x
[2024-10-07T06:03:59Z INFO  gpauth::auth_window] No response found in main resource
[2024-10-07T06:03:59Z INFO  gpauth::auth_window] Got invalid auth data, retrying...
```

Same issue running it with `sudo`. This is all working fine with `v1.4.9`.

---

For completeness, here's how I install these new packages on my NixOS (Hyprland / Wayland) machine:

```nix
environment.systemPackages = with pkgs; [ gpauth gpclient ];
```
