From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Fri, 09 Aug 2024 05:16:34 +0000
Message-ID: <332183.c2277168550@nixpkgs.nixlore.dev>
In-Reply-To: <332183@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#issuecomment-2277168550
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Responded to everything now. Thanks for the reviews everyone!

I have almost all the pieces of Kata support working now, so I'll open some follow-up PRs to do the following:
1) package the Kata Containers runtime and images in Nixpkgs
2) create an option like `services.k3s.kata-containers.enable = true` which turns on Kata Containers for the given node.
3) create an option like `services.k3s.nodeLabels = ["katacontainers.io/kata-runtime=true"]`

It's item 3) I haven't fully Nixified yet, and would appreciate any advice. We need to stick some node labels on the Kubernetes node to allow Kata containers to run, but I'm having a little trouble implementing something stateful like this.
* I could pass [--node-label](https://docs.k3s.io/advanced#node-labels-and-taints) as an option in `services.k3s.extraFlags`, but this only takes effect at registration time, when the node first joins the cluster. So you couldn't add or remove labels after cluster startup.
* I could manually run `kubectl label` in the `activateK3sContent` script. This would allow us to *add* the configured labels, but it would never delete any old ones.

The best solution for `services.k3s.nodeLabels` would be to either add or remove labels when the option is changed to bring the cluster to the desired state. So I guess the question is -- could I somehow get the options from the previously applied NixOS config? Maybe I could write them to a file or put them in some systemd hook? Or is there some other way to do this?
