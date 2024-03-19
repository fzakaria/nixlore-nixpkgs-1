From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Tue, 19 Mar 2024 13:33:21 +0000
Message-ID: <290122.rc1530377126@nixpkgs.nixlore.dev>
In-Reply-To: <290122.patch.f0887fa04002@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.patch.f0887fa04002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1530377126
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -27,6 +49,33 @@ in
> [...]
> +
> +    seamless = mkOption {
> +      default = true;
> +      type = types.bool;
> +      description = lib.mdDoc "Whether to enable seamless support";
> +    };
> +
> +    vmsvga = mkOption {

nit: For these options, is there any serious usecase where you would want to disable them from the guest perspective? I would also be fine with these being enabled all the time to simplify the module. These are typically configured from the host anyhow.
