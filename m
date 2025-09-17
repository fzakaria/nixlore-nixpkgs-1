From: "jeantil" <jeantil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Wed, 17 Sep 2025 07:22:08 +0000
Message-ID: <332296.c3301645320@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-3301645320
X-GitHub-Login: jeantil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it normal behavior to have to set things up with oc-ctl manually?

@sweenu I would say it not.

I was able to form  the thread network or join a thread network and check the network status through otbr's web interface just fine and it reflects the same information as ct-ctl ( check [my config](https://codeberg.org/jeantil/nixos-config/src/branch/main/systems/eidos/services/home-assistant.nix) its in a flake, I define an [otbr overlay](https://codeberg.org/jeantil/nixos-config/src/branch/main/flake.nix#L68) to reference the PR  and [include the module](https://codeberg.org/jeantil/nixos-config/src/branch/main/flake.nix#L86) to make the settings available.) 
I get the topology to display the topology if I use port 8081 for otbr-agent (since that port is hardcoded in the frontend)

All is not perfect yet for my case : I'm only able to provision devices directly from the host that runs otbr using the host's BT adapter and only using a direct manipulation of the matter-server ws as described in  this [post on ha discourse](https://community.home-assistant.io/t/ha-docker-with-otbr-docker/735288/14). 
External provision using a commissioner always fails on network connectivity even though all devices are on the same LAN.  I need to retry provisioning through the HA interface with my latest network settings but that would also be going through the host's BT adapter so not the most convenient.
This is definitely not normal but it can have many causes including my unifi networking gear so you might fare better.
