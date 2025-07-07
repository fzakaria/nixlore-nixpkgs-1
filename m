From: "stevenpetryk" <stevenpetryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRGB crashes
Date: Mon, 07 Jul 2025 18:22:38 +0000
Message-ID: <267915.c3046139624@nixpkgs.nixlore.dev>
In-Reply-To: <267915@nixpkgs.nixlore.dev>
References: <267915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267915#issuecomment-3046139624
X-GitHub-Login: stevenpetryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to resolve this. Note that it might be a pretty specific fix: I have an RTX 4080 super. There was a bug in v0.9 (which is the version the NixOS module uses) regarding `snprintf`—the second argument should be the remaining buffer length, not the total.

Here's the patch that got it working for me:
```diff
diff --git i/Controllers/GigabyteRGBFusion2GPUController/GigabyteRGBFusion2GPUControllerDetect.cpp w/Controllers/GigabyteRGBFusion2GPUController/GigabyteRGBFusion2GPUControllerDetect.cpp
index d07251b1..938addfa 100644
--- i/Controllers/GigabyteRGBFusion2GPUController/GigabyteRGBFusion2GPUControllerDetect.cpp
+++ w/Controllers/GigabyteRGBFusion2GPUController/GigabyteRGBFusion2GPUControllerDetect.cpp
@@ -55,7 +55,7 @@ bool TestForGigabyteRGBFusion2GPUController(i2c_smbus_interface* bus, unsigned c
         // Assemble C-string with respons for debugging
         char str[32];
         for(int idx = 0; idx < read_sz; ++idx)
-            snprintf(&str[5*idx], 32, " 0x%02X", data_readpkt[idx]);
+            snprintf(&str[5*idx], 32 - 5*idx, " 0x%02X", data_readpkt[idx]);
         LOG_DEBUG("[%s] at address 0x%02X invalid. Expected 0xAB [0x*] but received:%s", GIGABYTEGPU_CONTROLLER_NAME2, address, str);
         pass = false;
     }
```
(I just checked out a local copy of OpenRGB, made this change (after lots of debugging), and then overrode my NixOS config to point to this directory):
```nix
  services.hardware.openrgb.package.overrideAttrs = oldAttrs: {
    src = /home/steven/src/OpenRGB;
  };
```
But you could also just apply a patch file with `patches`.

Anyway, I'll look into seeing whether this is fixed upstream and whatnot.
