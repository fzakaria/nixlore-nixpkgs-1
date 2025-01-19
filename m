From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zap-chip: apack.json missing
Date: Sun, 19 Jan 2025 11:09:42 +0000
Message-ID: <374582.c2600812789@nixpkgs.nixlore.dev>
In-Reply-To: <374582@nixpkgs.nixlore.dev>
References: <374582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374582#issuecomment-2600812789
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify, the apack thing does not involve the ZAP GUI - at least not for me. My use case is just using it with the slc command line utility. Unfortunately that one isn't packaged in nixpkgs - I only have an [out-of-tree package](https://github.com/ius/zbminir2/blob/master/nix/slc.nix) for it.

(Would be nice to have that in nixpkgs as well, if it wasn't for the fact that Silabs doesn't provide versioned downloads and updates it every few months)

----

As for the GUI: just a little. It's the same GUI Silabs embeds in Simplicity Studio (i.e. their MCU IDE) for Zigbee cluster configuration.

To test that, you can load a `zcl_config.zap` file from their SDK, e.g. [zcl_config.zap](https://github.com/SiliconLabs/simplicity_sdk/blob/sisdk-2024.12/protocol/zigbee/app/projects/z3/zigbee_z3_light/config/zcl/zcl_config.zap) (passing it as a command line argument works). It does allow me to browse the cluster configuration, but it shows some errors and the 'generate' button doesn't do anything (afaik it's supposed to generate header files for inclusion in a C project).
