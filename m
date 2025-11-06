From: "jeantil" <jeantil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Thu, 06 Nov 2025 07:46:48 +0000
Message-ID: <332296.c3495599169@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-3495599169
X-GitHub-Login: jeantil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sweenu are you able to do phone based provisioning ? 
I still have issues with android based provisioning when using the nix setup (home assistant+matter+otbr) whereas booting the same machine on a home assistant USB stick on the exact same network I can do provisioning so I think the networking gear configuration is ok which leaves some networking config on the machine that runs the border router.
I can see the provisioning process start in otbr logs and the provisioned device briefly appears in otbr web but it fails to complet what seems to be the last step : reaching out back to the provisionning device to confirm network connectivity. 
My conclusion so far is that there is a network configuration issue in my nix setup, best guess but unproven is that the device once on the thread network is unable to reach the provisioning device or to receive its replies for some reason.
I  checked the net.ipv4.conf.* and net.ipv6.conf.* settings, went so far as to disable the firewall entirely to no avail it still gets stuck at the same step.
