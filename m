From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sat, 19 Oct 2024 22:03:52 +0000
Message-ID: <348588.rc1807488016@nixpkgs.nixlore.dev>
In-Reply-To: <348588.patch.80ea320fe72b@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.patch.80ea320fe72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1807488016
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,125 @@
> [...]
> +        "local-fs.target"
> +        "swap.target"
> +      ];
> +      requires = [
> +        "local-fs.target"
> +        "swap.target"
> +      ];
> +      wantedBy = [ "multi-user.target" ];

```suggestion
      wantedBy = [ "multi-user.target" ];
      documentation = [ "man:swapspace(8)" ];
```
If you like, you can add this back but I don't feel strongly either way, so feel free to not do this.
