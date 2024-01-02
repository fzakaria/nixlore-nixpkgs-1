From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Image repart improvements
Date: Tue, 02 Jan 2024 19:25:45 +0000
Message-ID: <277633.r1800883695@nixpkgs.nixlore.dev>
In-Reply-To: <277633@nixpkgs.nixlore.dev>
References: <277633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277633#pullrequestreview-1800883695
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It would be nice if we could also have the NixOS test check the values in `/etc/os-release`:

```patch
diff --git a/nixos/tests/appliance-repart-image.nix b/nixos/tests/appliance-repart-image.nix
index c845b65aab04..ff329b25bfeb 100644
--- a/nixos/tests/appliance-repart-image.nix
+++ b/nixos/tests/appliance-repart-image.nix
@@ -36,6 +36,9 @@ in
       };
     };

+    system.image.id = "appliance-test_0159.id";
+    system.image.version = "appliance-test_0159.version";
+
     image.repart = {
       name = "appliance-gpt-image";
       partitions = {
@@ -112,5 +115,10 @@ in
     assert "${bootLoaderConfigPath}" in bootctl_status
     assert "${kernelPath}" in bootctl_status
     assert "${initrdPath}" in bootctl_status
+
+    os_release = machine.succeed("cat /etc/os-release")
+    assert 'IMAGE_ID="appliance-test_0159.id"' in os_release
+    assert 'IMAGE_VERSION="appliance-test_0159.version"' in os_release
   '';
 }
```
