From: "stratdev3" <c.chateau@stratdev.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add podman slirp4netns change to rl-2411.section.md
Date: Thu, 26 Dec 2024 19:25:18 +0000
Message-ID: <368395.patch.bce4d9bf9c44@nixpkgs.nixlore.dev>
In-Reply-To: <368395@nixpkgs.nixlore.dev>
References: <368395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368395/commits/bce4d9bf9c44cdc63f9e65c70ffa739ec2b0eb1d
X-GitHub-Login: stratdev3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

podman is no longer default included with the optional network slirp4netns. show workaround
---
 nixos/doc/manual/release-notes/rl-2411.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 209655cc9925..aaeeb7953c6f 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -924,6 +924,8 @@
 
 - `buildNimSbom` was added as an alternative to `buildNimPackage`. `buildNimSbom` uses [SBOMs](https://cyclonedx.org/) to generate packages whereas `buildNimPackage` uses a custom JSON lockfile format.
 
+-  `podman` is no longer included with the optional network `slirp4netns` [313670](https://github.com/NixOS/nixpkgs/pull/313670). To use the podman `--network slirp4netns` parameter, you must add `slirp4netns` to the `environment.systemPackages`. Please note `slirp4netns` is deprecated and may be remove in futur version. If you use this driver to access the host from the container, there is a workaround in podman v5.2.3 that can be used until the [v5.3](https://linuxiac.com/podman-5-3-promises-an-enhanced-rootless-networking/). Include these parameters to the podman command `--network pasta:--map-guest-addr,169.254.1.2 --add-host host.containers.internal:169.254.1.2` and you host is reachable from `host.containers.internal`
+
 ## Detailed Migration Information {#sec-release-24.11-migration}
 
 ### `sound` options removal {#sec-release-24.11-migration-sound}
