From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.acme: remove `with lib;`
Date: Mon, 02 Sep 2024 22:09:02 +0000
Message-ID: <339101.rc1741265920@nixpkgs.nixlore.dev>
In-Reply-To: <339101.patch.03a0f9debeb0@nixpkgs.nixlore.dev>
References: <339101@nixpkgs.nixlore.dev> <339101.patch.03a0f9debeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339101#discussion_r1741265920
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -196,30 +195,30 @@ let
>      # FIXME when mkChangedOptionModule supports submodules, change to that.
>      # This is a workaround
>      extraDomains = data.extraDomainNames ++ (
> -      optionals
> -      (data.extraDomains != "_mkMergedOptionModule")
> +      lib.optionals
> +      (data.extraDomains != "_lib.mkMergedOptionModule")

I very much doubt this is correct. If the test passes then we should probably fix it to exercise this code path.
