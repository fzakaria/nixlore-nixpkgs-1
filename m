From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 24 Jul 2025 08:27:23 +0000
Message-ID: <416148.rc2227823633@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.35a25c4bd2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2227823633
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,529 @@
> [...]
> +    };
> +
> +    users = {
> +      users = {
> +        pangolin = {
> +          description = "Pangolin service user";
> +          group = "fossorial";
> +          isSystemUser = true;

```suggestion
          isSystemUser = true;
          packages = [ cfg.package ];
```
Now that `pangctl` is a thing, adding the package to the Pangolin system user's environment would allow people to access it without changing file permissions or using the `root` user.
This would need to be added to the future manual entry. Something along the lines of "To change the administrator user credentials, use `run0 -u pangolin pangctl ...`"
