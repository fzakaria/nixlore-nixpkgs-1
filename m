From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: guacamole-client: RDP has no sound - missing guac_common-svc plugin
Date: Thu, 27 Jun 2024 13:55:13 +0000
Message-ID: <322911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322911
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running guacamole I noticed that there is no sound when using a RDP connection.

Log gives me:

```
Jun 26 06:25:08 jus-law guacd[268277]: Cannot create static channel "rdpdr": failed to load "guac-common-svc" plugin for FreeRDP.
Jun 26 06:25:08 jus-law guacd[268277]: guacd[268277]: WARNING:        Cannot create static channel "rdpdr": failed to load "guac-common-svc" plugin for FreeRDP.
Jun 26 06:25:08 jus-law guacd[268277]: guacd[268277]: WARNING:        Support for the RDPDR channel (device redirection) could not be loaded. Drive redirection and printing will not work. Sound MAY not work.
Jun 26 06:25:08 jus-law guacd[268277]: Support for the RDPDR channel (device redirection) could not be loaded. Drive redirection and printing will not work. Sound MAY not work.
Jun 26 06:25:08 jus-law guacd[268277]: guacd[268277]: WARNING:        Cannot create static channel "rdpsnd": failed to load "guac-common-svc" plugin for FreeRDP.
Jun 26 06:25:08 jus-law guacd[268277]: guacd[268277]: WARNING:        Support for the RDPSND channel (audio output) could not be loaded. Sound will not work. Drive redirection and printing MAY not work.
Jun 26 06:25:08 jus-law guacd[268277]: Cannot create static channel "rdpsnd": failed to load "guac-common-svc" plugin for FreeRDP.
Jun 26 06:25:08 jus-law guacd[268277]: Support for the RDPSND channel (audio output) could not be loaded. Sound will not work. Drive redirection and printing MAY not work.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install guacamole
2. Setup user-mapping.xml
3. connect to a machine via guacamole rdp

### Expected behavior
There should also be sound submitted.

### Additional context
According to guacamole's troubleshooting the reason is as followed:

> RDP provides support for much of its feature set through static virtual channels. Sound support, for example is provided through the “RDPSND” channel. Device redirection for printers and drives is provided through “RDPDR”. To support these and other static virtual channels, libguac-client-rdp builds a plugin for FreeRDP called “guac-common-svc” which allows Guacamole to hook into the parts of FreeRDP that support virtual channels.
> 
> If libguac-client-rdp cannot load this plugin, support for any features which leverage static virtual channels will not work, and the reason will be logged. A likely explanation is that libguac-client-rdp was built from source, and the directory specified for FreeRDP’s installation location was incorrect. For FreeRDP to be able to find plugins, those plugins must be placed in the freerdp2/ subdirectory of whichever directory contains the libfreerdp2.so library.

https://guacamole.apache.org/doc/gug/troubleshooting.html#cannot-create-static-channel-name-failed-to-load-guac-common-svc-plugin-for-freerdp

### Notify maintainers
@drupol 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.35, NixOS, 24.11 (Vicuna), 24.11pre642660.a71e967ef369`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322911
