From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: introduce security.shadow.enable
Date: Sat, 18 May 2024 14:00:04 +0000
Message-ID: <312187.rc1605794468@nixpkgs.nixlore.dev>
In-Reply-To: <312187.patch.e4be9b1e1dda@nixpkgs.nixlore.dev>
References: <312187@nixpkgs.nixlore.dev> <312187.patch.e4be9b1e1dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312187#discussion_r1605794468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -138,101 +150,111 @@ in
> [...]
> -        mkSetuidRoot = source: {
> -          setuid = true;
> -          owner = "root";
> -          group = "root";
> -          inherit source;
> +      security.pam.services = {
> +        chsh = { rootOK = true; };
> +        chfn = { rootOK = true; };

```suggestion
        chsh.rootOK = true;
        chfn.rootOK = true;
```
