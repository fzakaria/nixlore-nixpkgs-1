From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 15:58:54 +0000
Message-ID: <345940.rc1786480226@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.697e7c67db6a@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.697e7c67db6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1786480226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/outposts.nix b/pkgs/by-name/au/authentik/outposts.nix
> @@ -1,4 +1,5 @@
> -{ callPackage }: {
> -  ldap = callPackage ./ldap.nix { };
> -  radius = callPackage ./radius.nix { };
> +{ callPackage, authentik }: {
> +  ldap = callPackage ./ldap.nix { authentik = authentik; };
> +  proxy = callPackage ./proxy.nix { authentik = authentik; };
> +  radius = callPackage ./radius.nix { authentik = authentik; };
>  }

```suggestion
  ldap = callPackage ./ldap.nix { inherit authentik; };
  proxy = callPackage ./proxy.nix { inherit authentik; };
  radius = callPackage ./radius.nix { inherit authentik; };
}
```
