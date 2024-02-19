From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/k3s: add etcd backend
Date: Mon, 19 Feb 2024 08:24:55 +0000
Message-ID: <288790.rc1494167021@nixpkgs.nixlore.dev>
In-Reply-To: <288790.patch.1930ecaa743a@nixpkgs.nixlore.dev>
References: <288790@nixpkgs.nixlore.dev> <288790.patch.1930ecaa743a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288790#discussion_r1494167021
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/etcd.nix b/nixos/tests/k3s/etcd.nix
> @@ -0,0 +1,101 @@
> [...]
> +    with subtest("should wait for service account to show up; takes a sec"):
> +        k3s.wait_until_succeeds("k3s kubectl get serviceaccount default")
> +
> +    with subtest("should create a sample secret object"):
> +        k3s.succeed("k3s kubectl create secret generic nixossecret --from-literal thesecret=abacadabra")
> +
> +    with subtest("should check if secret is correct"):
> +        k3s.wait_until_succeeds("test $(kubectl get secrets nixossecret -o json | jq -r .data.thesecret | base64 -d) == abacadabra")

We have a mix of `test` and `[[ ... ]]` for these sorts of assertions; I feel like we should stick with one for consistency, and I think `[[` is easier to read.
