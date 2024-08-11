From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Sun, 11 Aug 2024 11:23:28 +0000
Message-ID: <332183.c2282724903@nixpkgs.nixlore.dev>
In-Reply-To: <332183@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#issuecomment-2282724903
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The best solution for services.k3s.nodeLabels would be to either add or remove labels when the option is changed to bring the cluster to the desired state. So I guess the question is -- could I somehow get the options from the previously applied NixOS config? Maybe I could write them to a file or put them in some systemd hook? Or is there some other way to do this?

Yeah that's tricky. I guess the main "problem" is that the cluster inevitable will build up it's own state that can't be tracked in your Nix config. I like to think about it in the sense that Nix is great to get a cluster started with pre-defined characteristics, but even if you build two clusters from exactly the same config, they will be unique (e.g. think about creation timestamps and resource IDs) and will likely differ more the longer they are in operation. The hardest thing about managing node labels like you described is that AFAIK you cannot run `kubectl` commands from agent nodes, i.e. I don't think an agent can control its own labels freely after its onboarding. However, you could think about creating node resources where you track the labels and use the `services.k3s.manifests` option on a server node (which basically does a `kubectl apply`). Another option could be to delete the node every time the label changes and re-register it using the `--node-label` flag, although I think both options have their own drawbacks.

How often do your nodes change from being able to run kata containers to not being able to? Sounds like a thing that shouldn't change that much.
