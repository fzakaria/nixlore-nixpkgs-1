From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: document upkeep process
Date: Mon, 25 Mar 2024 09:20:13 +0000
Message-ID: <298479.rc1537263244@nixpkgs.nixlore.dev>
In-Reply-To: <298479.patch.7bdab22812e3@nixpkgs.nixlore.dev>
References: <298479@nixpkgs.nixlore.dev> <298479.patch.7bdab22812e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298479#discussion_r1537263244
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -71,3 +71,44 @@ In order to resolve this issue, we propose backporting not just new patch releas
> [...]
> +## K3s upkeep for nixpkgs maintainers
> +
> +* Whenever adding a new major/minor K3s version to nixpkgs:
> +  - update `k3s` alias to the latest version.
> +  - add a NixOS release note scheduling the removal of all K3s packages but the latest
> +  - include migration information from both Kubernetes and K3s projects
> +
> +* After every NixOS release, all K3s versions but the latest should be removed by K3s maintainers.

I'd clarify this point a little bit more, to avoid having the problem we had in the past (remember https://github.com/NixOS/nixpkgs/issues/213943#issue-1565759962?):

```suggestion
* After every NixOS release, all K3s versions but the latest should be removed by K3s maintainers.
  This way, next NixOS release will have at least one K3s release in common with the previous
  NixOS release. This will provide a smooth upgrade path for users.
```
