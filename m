From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Sun, 22 Oct 2023 20:17:39 +0000
Message-ID: <262347.rc1367963833@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367963833
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -0,0 +1,233 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "incus.service" ];
> +      after = [ "incus.service" ];
> +
> +      script = ''
> +        ${pkgs.coreutils}/bin/cat ${
> +          preseedFormat.generate "incus-preseed.yaml" cfg.preseed
> +        } | ${cfg.package}/bin/incus admin init --preseed

I believe the cat to stdin is unnecessary, this should do the trick.
```suggestion
        ${cfg.package}/bin/incus admin init --preseed <${
          preseedFormat.generate "incus-preseed.yaml" cfg.preseed
        }
```
