From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/k3s: add etcd backend
Date: Tue, 20 Feb 2024 13:15:52 +0000
Message-ID: <288790.rc1495807855@nixpkgs.nixlore.dev>
In-Reply-To: <288790.rc1494163851@nixpkgs.nixlore.dev>
References: <288790@nixpkgs.nixlore.dev> <288790.rc1494163851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288790#discussion_r1495807855
X-GitHub-Login: superherointj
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

I get that you are not in opposition to this. But just wanted to clarify a nuance.

> If this **was** an integration test for k3s

I think this is still an integration test. The nuance is:
Upstream k3s tests their k3s with their etcd.
Here is being tested nixpkgs's k3s with nixpkgs's etcd (using NixOS configuration module).

> if ... k8s ... change the etcd structure ... we can **reconsider the test** then.

If this test ever gets removed, it's not possible to guarantee etcd side is working as expected.
K3s could be using it's embedded sqlite and we would never know.
On breakage, I think, the test should be updated to reflect the new debug process.

I volunteer myself for fixing it anyway.
