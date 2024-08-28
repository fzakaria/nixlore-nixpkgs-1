From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: various fixes
Date: Wed, 28 Aug 2024 00:23:38 +0000
Message-ID: <337289.c2313802016@nixpkgs.nixlore.dev>
In-Reply-To: <337289@nixpkgs.nixlore.dev>
References: <337289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337289#issuecomment-2313802016
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that this is causing breakage, by removing the default value for `hardware.nvidia.open`?

I'm seeing
```
       … while evaluating the option `hardware.nvidia.gsp.enable':
```
```
       … while evaluating the option `hardware.nvidia.open':
       error: The option `hardware.nvidia.open' is used but not defined.
```

(See `nix eval --show-trace github:jcaesar/sysflake/943e73289543eba136640505343ef4cfcacd6b8f#nixosConfigurations.korsika.config.system.build.toplevel` for the full error I'm seeing on my flake.)

Re-adding that makes the error go away:
```diff
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -256,6 +256,7 @@ in

       open = lib.mkOption {
         example = true;
+        default = false;
         description = "Whether to enable the open source NVIDIA kernel module.";
         type = lib.types.bool;
         defaultText = lib.literalExpression ''
```

Was removing the default intentional? If not, I'll do a PR.

(For now, I'll just set `config.hardware.nvidia.open = false;` in my flake. It's a bit odd that I seem to be the only one?)
