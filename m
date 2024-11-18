From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire tests failing due to lack of ALSA plugin configuration
Date: Mon, 18 Nov 2024 16:33:47 +0000
Message-ID: <357004.c2483544370@nixpkgs.nixlore.dev>
In-Reply-To: <357004@nixpkgs.nixlore.dev>
References: <357004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357004#issuecomment-2483544370
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this here gets the plugins to load but then it still fails with *audio open error: Host is down*:

```patch
diff --git a/nixos/tests/installed-tests/pipewire.nix b/nixos/tests/installed-tests/pipewire.nix
index 6e69ada8612f..287d5ce86765 100644
--- a/nixos/tests/installed-tests/pipewire.nix
+++ b/nixos/tests/installed-tests/pipewire.nix
@@ -1,5 +1,14 @@
 { pkgs, makeInstalledTest, ... }:

-makeInstalledTest {
+makeInstalledTest rec {
   tested = pkgs.pipewire;
+  # required for the pipewire alsa plugins
+  testConfig = {
+    virtualisation.qemu.options = [ "-audio driver=none,model=virtio" ];
+    services.pipewire = {
+      enable = true;
+      package = tested;
+      alsa.enable = true;
+    };
+  };
 }
```

(note: given that it always uses the *pkgs.pipewire* for *tested* anyway I don't think that tests would've worked with *override* anyway, so the test always tests the default pipewire provided by nixpkgs I think, which makes the *package* definition woefully redundant)

Looking at `aplay -l` I can definitely see an audio device, which means something else is going wrong here, so at least this isn't a simple fix, explaining why it's a known issue.
Just leaving this here so that someone in the future might use this to get the tests working, but I'm a bit lost here so it's probably not me who's gonna do that.
