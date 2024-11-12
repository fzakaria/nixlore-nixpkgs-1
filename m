From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: refactor k3s multi node test
Date: Tue, 12 Nov 2024 06:59:21 +0000
Message-ID: <355230.rc1837571548@nixpkgs.nixlore.dev>
In-Reply-To: <355230.patch.cd96421ea908@nixpkgs.nixlore.dev>
References: <355230@nixpkgs.nixlore.dev> <355230.patch.cd96421ea908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355230#discussion_r1837571548
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/multi-node.nix b/nixos/tests/k3s/multi-node.nix
> @@ -183,52 +179,42 @@ import ../make-test-python.nix (
> [...]
> +
> +        server.succeed("k3s kubectl cluster-info")
> +        # Also wait for our service account to show up; it takes a sec
> +        server.wait_until_succeeds("k3s kubectl get serviceaccount default")
> +
> +        # Now create a pod on each node via a daemonset and verify they can talk to each other.
> +        server.succeed("k3s kubectl apply -f ${networkTestDaemonset}")
> +        server.succeed("k3s kubectl rollout status daemonset test")

I'm not entirely sure whether that has the same semantics as before.
Wouldn't this also succeed if a node becomes unschedulable for whatever reason?
