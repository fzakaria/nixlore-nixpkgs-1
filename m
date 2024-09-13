From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Fri, 13 Sep 2024 15:04:23 +0000
Message-ID: <341598.rc1759035553@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1759035553
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crab-hole.nix b/nixos/modules/services/networking/crab-hole.nix
> @@ -0,0 +1,352 @@
> [...]
> +
> +      workDir = mkOption {
> +        type = types.str;
> +        default = "/var/lib/crab-hole";
> +        description = "Crab-holes data directory.";
> +      };
> +
> +      config = mkOption {

This looks overly complicated to me.
Is there a reason it's not a regular [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)-style settings option?

```suggestion
      settings = mkOption {
```
