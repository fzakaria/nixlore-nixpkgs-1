From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.k3s: There is no way of uninstalling, breaking reproducibility
Date: Mon, 05 May 2025 18:04:46 +0000
Message-ID: <404216.c2851890646@nixpkgs.nixlore.dev>
In-Reply-To: <404216@nixpkgs.nixlore.dev>
References: <404216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404216#issuecomment-2851890646
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euank Thanks for the reply! I had a similar realization after making the post but I couldn't quite put it into words. Your distinction of build vs run time reproducibility helps. Regarding your questions, no I don't know of any such modules. The breakge was that I was trying to setup a k3s cluster and for whatever reason had to re-do the server node (non nixos) multiple times, and my client would "remember" the past iteration and be in a somewhat broken but not complaining state. I solved it by nuking /var/lib/{cni, kubelet, k3s,...}. In hindsight my characterization of modules in the original post was incorrect, and thanks for correcting my mistake.

@superherointj I guess my ask is that it would be nice to have `clusterReset = true;` as an option in the module. This would be needed for say joining a k3s agent to a different node, or converting a node to a server etc. I just realized it could also be something similar to how agenix does "generations". Basically a way in the module to "start from scratch' - doesn't have to be deleting previous state.
