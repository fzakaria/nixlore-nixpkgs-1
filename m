From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] rke2: fix used package in version test
Date: Thu, 06 Feb 2025 14:01:06 +0000
Message-ID: <379844.patch.ccf004626d26@nixpkgs.nixlore.dev>
In-Reply-To: <379844@nixpkgs.nixlore.dev>
References: <379844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379844/commits/ccf004626d261b7f6f16fd8a37655ab9556c695e
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the right rke2 package in testVersion, instead of using the rke2
package, which points to rke2_stable, for all tests.
---
 .../networking/cluster/rke2/builder.nix       | 195 +++++++++---------
 1 file changed, 98 insertions(+), 97 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
index 9e5e02f5b023..21c173021bd4 100644
--- a/pkgs/applications/networking/cluster/rke2/builder.nix
+++ b/pkgs/applications/networking/cluster/rke2/builder.nix
@@ -41,107 +41,108 @@ lib:
   # Testing dependencies
   nixosTests,
   testers,
-  rke2,
 }:
+let
+  rke2 = buildGoModule rec {
+    pname = "rke2";
+    version = rke2Version;
+
+    src = fetchzip {
+      url = "https://github.com/rancher/rke2/archive/refs/tags/v${rke2Version}.tar.gz";
+      hash = "${rke2TarballHash}";
+    };
 
-buildGoModule rec {
-  pname = "rke2";
-  version = rke2Version;
+    vendorHash = rke2VendorHash;
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    # Important utilities used by the kubelet.
+    # See: https://github.com/kubernetes/kubernetes/issues/26093#issuecomment-237202494
+    # Notice the list in that issue is stale, but as a redundancy reservation.
+    buildInputs = [
+      procps # pidof pkill
+      coreutils # uname touch env nice du
+      util-linux # lsblk fsck mkfs nsenter mount umount
+      ethtool # ethtool
+      socat # socat
+      iptables # iptables iptables-restore iptables-save
+      bridge-utils # brctl
+      iproute2 # ip tc
+      kmod # modprobe
+      lvm2 # dmsetup
+    ];
 
-  src = fetchzip {
-    url = "https://github.com/rancher/rke2/archive/refs/tags/v${rke2Version}.tar.gz";
-    hash = "${rke2TarballHash}";
-  };
+    # See: https://github.com/rancher/rke2/blob/e7f87c6dd56fdd76a7dab58900aeea8946b2c008/scripts/build-binary#L27-L38
+    ldflags = [
+      "-w"
+      "-X github.com/k3s-io/k3s/pkg/version.GitCommit=${lib.substring 0 6 rke2Commit}"
+      "-X github.com/k3s-io/k3s/pkg/version.Program=${pname}"
+      "-X github.com/k3s-io/k3s/pkg/version.Version=v${version}"
+      "-X github.com/k3s-io/k3s/pkg/version.UpstreamGolang=go${go.version}"
+      "-X github.com/rancher/rke2/pkg/images.DefaultRegistry=docker.io"
+      "-X github.com/rancher/rke2/pkg/images.DefaultEtcdImage=rancher/hardened-etcd:${etcdVersion}"
+      "-X github.com/rancher/rke2/pkg/images.DefaultKubernetesImage=rancher/hardened-kubernetes:${k8sImageTag}"
+      "-X github.com/rancher/rke2/pkg/images.DefaultPauseImage=rancher/mirrored-pause:${pauseVersion}"
+      "-X github.com/rancher/rke2/pkg/images.DefaultRuntimeImage=rancher/rke2-runtime:${dockerizedVersion}"
+      "-X github.com/rancher/rke2/pkg/images.DefaultCloudControllerManagerImage=rancher/rke2-cloud-provider:${ccmVersion}"
+    ];
 
-  vendorHash = rke2VendorHash;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  # Important utilities used by the kubelet.
-  # See: https://github.com/kubernetes/kubernetes/issues/26093#issuecomment-237202494
-  # Notice the list in that issue is stale, but as a redundancy reservation.
-  buildInputs = [
-    procps # pidof pkill
-    coreutils # uname touch env nice du
-    util-linux # lsblk fsck mkfs nsenter mount umount
-    ethtool # ethtool
-    socat # socat
-    iptables # iptables iptables-restore iptables-save
-    bridge-utils # brctl
-    iproute2 # ip tc
-    kmod # modprobe
-    lvm2 # dmsetup
-  ];
-
-  # See: https://github.com/rancher/rke2/blob/e7f87c6dd56fdd76a7dab58900aeea8946b2c008/scripts/build-binary#L27-L38
-  ldflags = [
-    "-w"
-    "-X github.com/k3s-io/k3s/pkg/version.GitCommit=${lib.substring 0 6 rke2Commit}"
-    "-X github.com/k3s-io/k3s/pkg/version.Program=${pname}"
-    "-X github.com/k3s-io/k3s/pkg/version.Version=v${version}"
-    "-X github.com/k3s-io/k3s/pkg/version.UpstreamGolang=go${go.version}"
-    "-X github.com/rancher/rke2/pkg/images.DefaultRegistry=docker.io"
-    "-X github.com/rancher/rke2/pkg/images.DefaultEtcdImage=rancher/hardened-etcd:${etcdVersion}"
-    "-X github.com/rancher/rke2/pkg/images.DefaultKubernetesImage=rancher/hardened-kubernetes:${k8sImageTag}"
-    "-X github.com/rancher/rke2/pkg/images.DefaultPauseImage=rancher/mirrored-pause:${pauseVersion}"
-    "-X github.com/rancher/rke2/pkg/images.DefaultRuntimeImage=rancher/rke2-runtime:${dockerizedVersion}"
-    "-X github.com/rancher/rke2/pkg/images.DefaultCloudControllerManagerImage=rancher/rke2-cloud-provider:${ccmVersion}"
-  ];
-
-  tags = [
-    "no_cri_dockerd"
-    "no_embedded_executor"
-    "no_stage"
-    "sqlite_omit_load_extension"
-    "selinux"
-    "netgo"
-    "osusergo"
-  ];
-
-  subPackages = [ "." ];
-
-  installPhase = ''
-    install -D $GOPATH/bin/rke2 $out/bin/rke2
-    wrapProgram $out/bin/rke2 \
-      --prefix PATH : ${lib.makeBinPath buildInputs}
-
-    install -D ./bundle/bin/rke2-killall.sh $out/bin/rke2-killall.sh
-    wrapProgram $out/bin/rke2-killall.sh \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          systemd
-          gnugrep
-          gnused
-        ]
-      } \
-      --prefix PATH : ${lib.makeBinPath buildInputs}
-  '';
-
-  doCheck = false;
-
-  passthru.updateScript = updateScript;
-
-  passthru.tests =
-    {
-      version = testers.testVersion {
-        package = rke2;
-        version = "v${version}";
+    tags = [
+      "no_cri_dockerd"
+      "no_embedded_executor"
+      "no_stage"
+      "sqlite_omit_load_extension"
+      "selinux"
+      "netgo"
+      "osusergo"
+    ];
+
+    subPackages = [ "." ];
+
+    installPhase = ''
+      install -D $GOPATH/bin/rke2 $out/bin/rke2
+      wrapProgram $out/bin/rke2 \
+        --prefix PATH : ${lib.makeBinPath buildInputs}
+
+      install -D ./bundle/bin/rke2-killall.sh $out/bin/rke2-killall.sh
+      wrapProgram $out/bin/rke2-killall.sh \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            systemd
+            gnugrep
+            gnused
+          ]
+        } \
+        --prefix PATH : ${lib.makeBinPath buildInputs}
+    '';
+
+    doCheck = false;
+
+    passthru.updateScript = updateScript;
+
+    passthru.tests =
+      {
+        version = testers.testVersion {
+          package = rke2;
+          version = "v${version}";
+        };
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        inherit (nixosTests) rke2;
       };
-    }
-    // lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      inherit (nixosTests) rke2;
-    };
 
-  meta = with lib; {
-    homepage = "https://github.com/rancher/rke2";
-    description = "RKE2, also known as RKE Government, is Rancher's next-generation Kubernetes distribution";
-    changelog = "https://github.com/rancher/rke2/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      zimbatm
-      zygot
-    ];
-    mainProgram = "rke2";
-    platforms = platforms.linux;
+    meta = with lib; {
+      homepage = "https://github.com/rancher/rke2";
+      description = "RKE2, also known as RKE Government, is Rancher's next-generation Kubernetes distribution";
+      changelog = "https://github.com/rancher/rke2/releases/tag/v${version}";
+      license = licenses.asl20;
+      maintainers = with maintainers; [
+        zimbatm
+        zygot
+      ];
+      mainProgram = "rke2";
+      platforms = platforms.linux;
+    };
   };
-}
+in
+rke2
