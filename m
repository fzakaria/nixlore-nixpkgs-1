From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/k3s: add etcd backend
Date: Tue, 20 Feb 2024 11:50:02 +0000
Message-ID: <288790.rc1495689383@nixpkgs.nixlore.dev>
In-Reply-To: <288790.rc1494163851@nixpkgs.nixlore.dev>
References: <288790@nixpkgs.nixlore.dev> <288790.rc1494163851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288790#discussion_r1495689383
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

The thing we really want confidence for here is that the nixos module / k3s configured to use etcd are actually using etcd, and the exposed user functionality works.

If this was an integration test for k3s, testing that etcd's contents are what's expected would make sense since that's part of k3s's integration with etcd.
In NixOS's case, the surface area we care about is just that the k3s config options make k3s actually use etcd, and the functionality of k3s works.

This does test that k3s is actually using etcd well, so in that sense it's a good test for sure! And in practice, I don't know of another way to test that, so this might be our best bet.

I didn't realize it tested something you actually used yourself as well, which is another point in factor of the test being useful.

Anyway, taking it all together, I'm fine merging this test. In practice I expect it to be stable, and if it turns out k8s does change the etcd structure more often than, say, once every 2 years, we can reconsider the test then.

Thanks for writing it!
