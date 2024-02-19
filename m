From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/k3s: add etcd backend
Date: Mon, 19 Feb 2024 08:23:17 +0000
Message-ID: <288790.rc1494163851@nixpkgs.nixlore.dev>
In-Reply-To: <288790.patch.1930ecaa743a@nixpkgs.nixlore.dev>
References: <288790@nixpkgs.nixlore.dev> <288790.patch.1930ecaa743a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288790#discussion_r1494163851
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/etcd.nix b/nixos/tests/k3s/etcd.nix
> @@ -0,0 +1,101 @@
> [...]
> +    with subtest("should create a sample secret object"):
> +        k3s.succeed("k3s kubectl create secret generic nixossecret --from-literal thesecret=abacadabra")
> +
> +    with subtest("should check if secret is correct"):
> +        k3s.wait_until_succeeds("test $(kubectl get secrets nixossecret -o json | jq -r .data.thesecret | base64 -d) == abacadabra")
> +
> +    with subtest("should have a secret in database"):
> +        etcd.wait_until_succeeds("[[ $(etcdctl get /registry/secrets/default/nixossecret | head -c1 | wc -c) -ne 0 ]]")

This feels a little odd to test.

I think the etcd structure k8s uses isn't guaranteed and can be broken, and for example has been in the past with the etcd 2-> 3 migration.

Because of that, it feels a little fragile to read this structure out of etcd.

I do get the appeal of verifying it's using the etcd backend, and I don't think they're going to change the structure anytime soon (it feels like it might be ossified at this point), but it still feels like a wrong thing to test.

I'm not going to block on this, just observe that I think k8s is within its right to break this test.
