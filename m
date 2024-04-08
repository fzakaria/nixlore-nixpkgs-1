From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable RT1308 sound support module
Date: Mon, 08 Apr 2024 20:56:15 +0000
Message-ID: <302651.c2043628059@nixpkgs.nixlore.dev>
In-Reply-To: <302651@nixpkgs.nixlore.dev>
References: <302651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302651#issuecomment-2043628059
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already enabled in the default kernel config:
```
❯ cat $(nix build nixpkgs\#linux.configfile --print-out-paths) | grep SND_SOC_RT1308
CONFIG_SND_SOC_RT1308=m
CONFIG_SND_SOC_RT1308_SDW=m

❯ cat $(nix build nixpkgs\#linux_6_8.configfile --print-out-paths) | grep SND_SOC_RT1308
CONFIG_SND_SOC_RT1308=m
CONFIG_SND_SOC_RT1308_SDW=m

❯ cat $(nix build nixpkgs\#linux_6_6.configfile --print-out-paths) | grep SND_SOC_RT1308
CONFIG_SND_SOC_RT1308=m
CONFIG_SND_SOC_RT1308_SDW=m

❯ cat $(nix build nixpkgs\#linux_6_1.configfile --print-out-paths) | grep SND_SOC_RT1308
CONFIG_SND_SOC_RT1308=m
CONFIG_SND_SOC_RT1308_SDW=m

❯ cat $(nix build nixpkgs\#linux_5_15.configfile --print-out-paths) | grep SND_SOC_RT1308
CONFIG_SND_SOC_RT1308=m
CONFIG_SND_SOC_RT1308_SDW=m
```
