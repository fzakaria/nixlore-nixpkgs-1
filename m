From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: return to merged runtime directory; preserve runtime directories
Date: Tue, 26 Dec 2023 18:20:07 +0000
Message-ID: <274460.c1869702893@nixpkgs.nixlore.dev>
In-Reply-To: <274460@nixpkgs.nixlore.dev>
References: <274460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274460#issuecomment-1869702893
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd will put the runtime dir under `/run/private` and hide that behind a symlink if `RuntimeDirectoryPreserve` is anything other than `no`. I'm not sure why, but [they have a check for this](https://github.com/systemd/systemd-stable/blob/2c9e1ae02a74bd5383065885941aa272bbe0d1f8/src/core/execute.c#L283-L284). See also systemd/systemd#7260. 


Anyway, a suboptimal but working way to fix this is something like this:

```patch
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/kea.nix b/nixos/modules/services/monitoring/prometheus/exporters/kea.nix
index ed33c72f644f..3abb6ff6bdf8 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/kea.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/kea.nix
@@ -31,13 +31,15 @@ in {
     ];
     serviceConfig = {
       User = "kea";
+      DynamicUser = true;
       ExecStart = ''
         ${pkgs.prometheus-kea-exporter}/bin/kea-exporter \
           --address ${cfg.listenAddress} \
           --port ${toString cfg.port} \
           ${concatStringsSep " " cfg.controlSocketPaths}
       '';
-      SupplementaryGroups = [ "kea" ];
+      RuntimeDirectory = "kea";
+      RuntimeDirectoryPreserve = true;
       RestrictAddressFamilies = [
         # Need AF_UNIX to collect data
         "AF_UNIX"

```

This sets up all the bind mount magic to give the exporter service access to the runtime dir, but we do end up running the exporter under the same user/group.
