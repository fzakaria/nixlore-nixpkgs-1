From: "jarjee" <jarjee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.gateway: Can no longer start client
Date: Mon, 20 Jan 2025 06:41:40 +0000
Message-ID: <375254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375254
X-GitHub-Login: jarjee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Within the last few weeks or so, it looks like Jetbrains has changed how they're invoking the remote client. This used to work fine, but as far as I can tell they're now they're running a `jetbrains_client` executable (not a script).

`patchelf` does seem to fix this; although I did get another error which stopped me from continuing:
```
   1 [ERROR] xplat_launcher::ui: Failed to show error message: NoImplementation
Cannot start the IDE
Cannot start the runtime

Caused by:
    0: Failed to load 'libjvm.so'
    1: /nix/store/48y5x2bgbjdzgbjkbphxaf08yahif0yc-jetbrains-jdk-jcef-21.0.4-b598.4/lib/server/libjvm.so: cannot open shared object file: No such file or directory
```

This appears to be similar to an issue [we had in the past with Rust Rover](https://github.com/NixOS/nixpkgs/issues/351524), I think that might just be a me issue with how I configured the `JETBRAINS_CLIENT_JDK` environment variable when investigating.

Mangling this executable seems to cause the Jetbrains gateway to reextract the client & overwrite whatever was changed. I suspect that we may need to [start running the gateway in a fhs env](https://discourse.nixos.org/t/jetbrains-gateway-client-support-on-nixos/18108/2), because they're constantly downloading binaries on the users behalf.

### Steps to reproduce

(Assuming docker)
- Set up a container to ssh into
```
docker run -d -p 2222:22 ubuntu /bin/bash -c "apt-get update && apt-get install -y openssh-server sudo && mkdir -p /var/run/sshd && echo 'ubuntu:securepassword' | chpasswd && sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config && sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config && service ssh start && tail -f /dev/null"
```
- Using the gateway, create a new ssh connection:
   - username: `ubuntu`
   - password: `securepassword`
   - port: `2222`
- open a project with the new SSH connection (I've been using Intellij, but this problem I think might occur with any of the clients)
- wait for the remote backend & client to download
- client should fail to start, and can be seen in the logs. Should successfully start the remote backend however (can be seen with a red square next to the running project).


### Expected behaviour

Should be able to run the client.

### Screenshots

_No response_

### Relevant log output

```console
2025-01-20 17:01:54,028 [5054489]   INFO - #c.i.r.d.CodeWithMeClientDownloader - Starting JetBrains Client process (attempts left: 1): /home/nathan/.cache/JetBrains/JetBrainsClientDist/JetBrainsClient-251.14649.49.tar.gz-8af2608468.ide.d/JetBrainsClient-251.14649.49/bin/jetbrains_client [thinClient, gwws://127.0.0.1:63342/gateway/clientLink?uid=5e2beb07-11a5-4859-af83-f2b7386a92c5#jt=b6c7c3c3-0fb5-428d-8e9f-4ac3d2fb7e85&p=IU&fp=8B694F3659FC0A07B6FF3CBF1B480751A0008B97E0E6D28490C6AE984B81B7FC&cb=251.14649.49&jb=21.0.5b750.29&gtw_build=243.22562.252&remoteId=localhost&newUi=true]
2025-01-20 17:01:54,044 [5054505]   INFO - #c.i.r.d.CodeWithMeClientDownloader - GUEST OUTPUT: /home/nathan/.cache/JetBrains/JetBrainsClientDist/JetBrainsClient-251.14649.49.tar.gz-8af2608468.ide.d/JetBrainsClient-251.14649.49/bin/jetbrains_client thinClient gwws://127.0.0.1:63342/gateway/clientLink?uid=5e2beb07-11a5-4859-af83-f2b7386a92c5#jt=b6c7c3c3-0fb5-428d-8e9f-4ac3d2fb7e85&p=IU&fp=8B694F3659FC0A07B6FF3CBF1B480751A0008B97E0E6D28490C6AE984B81B7FC&cb=251.14649.49&jb=21.0.5b750.29&gtw_build=243.22562.252&remoteId=localhost&newUi=true

2025-01-20 17:01:54,045 [5054506]   INFO - #c.i.r.d.CodeWithMeClientDownloader - GUEST OUTPUT: Could not start dynamically linked executable: /home/nathan/.cache/JetBrains/JetBrainsClientDist/JetBrainsClient-251.14649.49.tar.gz-8af2608468.ide.d/JetBrainsClient-251.14649.49/bin/jetbrains_client

2025-01-20 17:01:54,045 [5054506]   INFO - #c.i.r.d.CodeWithMeClientDownloader - GUEST OUTPUT: NixOS cannot run dynamically linked executables intended for generic

2025-01-20 17:01:54,045 [5054506]   INFO - #c.i.r.d.CodeWithMeClientDownloader - GUEST OUTPUT: linux environments out of the box. For more information, see:

2025-01-20 17:01:54,045 [5054506]   INFO - #c.i.r.d.CodeWithMeClientDownloader - GUEST OUTPUT: https://nix.dev/permalink/stub-ld

2025-01-20 17:01:54,045 [5054506]   INFO - #c.i.r.d.CodeWithMeClientDownloader - Guest process terminated, exit code 127
2025-01-20 17:01:54,045 [5054506]   WARN - #c.i.r.d.CodeWithMeClientDownloader - Running client process failed after specified number of attempts
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.124, NixOS, 24.11 (Vicuna), 24.11.20250114.9c6b49a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nathan/.config/nix/nix.conf:/nix/store/qk1w70pj4wkikv0mjif8x76iwkj51n24-kservice-5.116.0-bin/etc/xdg/nix/nix.conf:/nix/store/vmy1jy3kx91v99y4r4kba9s70jn3a40v-at-spi2-core-2.54.0/etc/xdg/nix/nix.conf:/home/nathan/.config/kdedefaults/nix/nix.conf:/nix/store/dfkn7zjam6vhrfr8ycp4sr8p757qv819-plasma-workspace-5.27.11.1/etc/xdg/nix/nix.conf:/nix/store/pgdj1lcdmmjrm5g7zbdcx2nmcfpnvkzd-kdelibs4support-5.116.0/etc/xdg/nix/nix.conf:/nix/store/016w2wdwclcncpik3kx2aj99cd8qf61n-baloo-5.116.0/etc/xdg/nix/nix.conf:/nix/store/qk1w70pj4wkikv0mjif8x76iwkj51n24-kservice-5.116.0-bin/etc/xdg/nix/nix.conf:/nix/store/hhgki452aa2ygqd6066zpjscjrqd2vkq-kio-5.116.0/etc/xdg/nix/nix.conf:/nix/store/xnd4yyhb3bfrlm2nzkzh5c5q5z7mi5yy-kxmlgui-5.116.0-bin/etc/xdg/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nathan/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nathan/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nathan/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/10svq03nhia9ag99jqh29qmarmmv33bi-lix-2.91.1/share`
 - channels(nathan): `""`
 - nixpkgs: `/nix/store/2csx2kkb2hxyxhhmg2xs9jfyypikwwk6-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375254
