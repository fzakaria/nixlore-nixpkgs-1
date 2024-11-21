From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Thu, 21 Nov 2024 20:04:47 +0000
Message-ID: <357717.c2492158488@nixpkgs.nixlore.dev>
In-Reply-To: <357717@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#issuecomment-2492158488
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested this PR but on my system I need the following for the PCIe Coral to work as described [here](https://coral.ai/docs/m2/get-started/#requirements)
```nix
users.groups.apex = {};

services.udev.extraRules = ''
  SUBSYSTEM=="apex", MODE="0660", GROUP="apex"
'';

systemd.services.frigate.serviceConfig.SupplementaryGroups = "apex";
```
