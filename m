From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: refactor k3s multi node test
Date: Tue, 12 Nov 2024 09:44:26 +0000
Message-ID: <355230.rc1837786794@nixpkgs.nixlore.dev>
In-Reply-To: <355230.rc1837571548@nixpkgs.nixlore.dev>
References: <355230@nixpkgs.nixlore.dev> <355230.rc1837571548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355230#discussion_r1837786794
X-GitHub-Login: rorosen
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

As long as we don't set a node selector and don't set any taints on nodes, this schedules a pod on every node. But indeed this only waits for successful rollout of the daemonset, instead of verifying that 3 pods are ready. I don't think this makes a difference here but I will just revert the check so that it does exactly the same as before.
