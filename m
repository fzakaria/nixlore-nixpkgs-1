From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/k3s: add etcd backend
Date: Wed, 14 Feb 2024 14:09:32 +0000
Message-ID: <288790.rc1489522920@nixpkgs.nixlore.dev>
In-Reply-To: <288790.patch.1930ecaa743a@nixpkgs.nixlore.dev>
References: <288790@nixpkgs.nixlore.dev> <288790.patch.1930ecaa743a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288790#discussion_r1489522920
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/etcd.nix b/nixos/tests/k3s/etcd.nix
> @@ -0,0 +1,101 @@
> [...]
> +        etcd.wait_until_fails("[[ $(etcdctl get /registry/secrets/default/nixossecret | head -c1 | wc -c) -ne 0 ]]")
> +
> +    with subtest("should shutdown k3s and etcd"):
> +        k3s.shutdown()
> +        etcd.shutdown()
> +  '';
> +
> +  meta.maintainers = k3s.meta.maintainers;

```suggestion
  meta.maintainers = k3s.meta.maintainers ++ etcd.meta.maintainers;
```
Would etcd maintainers be okay adding etcd maintainers here?
