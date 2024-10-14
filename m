From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Mon, 14 Oct 2024 23:12:35 +0000
Message-ID: <348588.rc1800218730@nixpkgs.nixlore.dev>
In-Reply-To: <348588.patch.80ea320fe72b@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.patch.80ea320fe72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1800218730
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,106 @@
> [...]
> +          };
> +          upper_freelimit = mkOption {
> +            type = types.ints.between 0 100;
> +            default = 60;
> +            description = "Upper free-space threshold: if the percentage of free space exceeds this number, swapspace will attempt to free up swapspace";
> +          };
> +          freetarget = mkOption {
> +            type = types.ints.between 0 100;

```suggestion
            type = types.ints.between 2 99;
```
See https://github.com/Tookmund/Swapspace/blob/9342d856ccc4c382c0c624e985d9c2b7b9fd9f57/src/opts.c#L100.
