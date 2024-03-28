From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: init at 4.4.1
Date: Thu, 28 Mar 2024 17:10:32 +0000
Message-ID: <298938.rc1543334890@nixpkgs.nixlore.dev>
In-Reply-To: <298938.patch.17d73dc9a13e@nixpkgs.nixlore.dev>
References: <298938@nixpkgs.nixlore.dev> <298938.patch.17d73dc9a13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298938#discussion_r1543334890
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/davis.nix b/nixos/tests/davis.nix
> @@ -0,0 +1,57 @@
> +import ./make-test-python.nix (
> +  { lib, pkgs, ... }:
> +
> +  {
> +    name = "davis";
> +
> +    meta.maintainers = with lib.maintainers; [ ];

```suggestion
    meta.maintainers = with lib.maintainers; [ ];
```
This could be in sync with package that this is testing: `davis.meta.maintainers`
If someone does not want to follow a certain file, it is possible to filter them out of it. This way maintainers only need to add themselves once. I think this pattern is better.
What I have observed is, people remember to add themselves to package but forget to add themselves to nixos modules and even more often forget to add themselves to tests.
