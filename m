From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: add docs for external containerd
Date: Wed, 21 May 2025 09:57:32 +0000
Message-ID: <409350.patch.e6c8d3b0051f@nixpkgs.nixlore.dev>
In-Reply-To: <409350@nixpkgs.nixlore.dev>
References: <409350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409350/commits/e6c8d3b0051fd87baf28d6af2511180687fbad0d
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../k3s/docs/examples/EXTERNAL_CONTAINERD.md  | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/k3s/docs/examples/EXTERNAL_CONTAINERD.md

diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/EXTERNAL_CONTAINERD.md b/pkgs/applications/networking/cluster/k3s/docs/examples/EXTERNAL_CONTAINERD.md
new file mode 100644
index 000000000000..7a6d9859ee50
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/EXTERNAL_CONTAINERD.md
@@ -0,0 +1,36 @@
+# Using an external Containerd
+
+K3s ships with its own containerd binary, however, sometimes it's necessary to use an external
+containerd. This can be done in a few lines of configuration.
+
+## Configure Containerd
+
+```nix
+virtualisation.containerd = {
+  enable = true;
+  settings.plugins."io.containerd.grpc.v1.cri".cni = {
+    bin_dir = "/var/lib/rancher/k3s/data/current/bin";
+    conf_dir = "/var/lib/rancher/k3s/agent/etc/cni/net.d";
+  };
+  # Optionally, configure containerd to use the k3s pause image
+  settings.plugins."io.containerd.grpc.v1.cri" = {
+    sandbox_image = "docker.io/rancher/mirrored-pause:3.6";
+  };
+};
+```
+
+## Configure k3s
+
+```nix
+services.k3s = {
+  enable = true;
+  extraFlags = [ "--container-runtime-endpoint unix:///run/containerd/containerd.sock" ];
+};
+```
+
+## Importing Container Images
+
+K3s provides the `services.k3s.images` option to import container images at startup. This option
+does **not** work with an external containerd, but you can import the images via
+`ctr -n=k8s.io image import /var/lib/rancher/k3s/agent/images/*`. Note that you need to set the
+`k8s.io` namespace to make the images available to the cluster.
