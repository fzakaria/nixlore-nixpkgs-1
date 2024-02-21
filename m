From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/k3s: add etcd backend
Date: Wed, 21 Feb 2024 02:13:13 +0000
Message-ID: <288790.rc1496780681@nixpkgs.nixlore.dev>
In-Reply-To: <288790.rc1494163851@nixpkgs.nixlore.dev>
References: <288790@nixpkgs.nixlore.dev> <288790.rc1494163851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288790#discussion_r1496780681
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

Yup, understood. I think we agree overall.

Being sure that k3s is using etcd is a critical part of the test, and this is the mechanism we've picked for that.

Thanks for talking through it more!
