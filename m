From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add thunderbird policies
Date: Thu, 16 May 2024 13:47:11 +0000
Message-ID: <311669.rc1603388495@nixpkgs.nixlore.dev>
In-Reply-To: <311669.rc1602744171@nixpkgs.nixlore.dev>
References: <311669@nixpkgs.nixlore.dev> <311669.rc1602744171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311669#discussion_r1603388495
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/thunderbird.nix b/nixos/modules/programs/thunderbird.nix
> @@ -0,0 +1,97 @@
> [...]
> +    environment.etc =
> +      let
> +        policiesJSON = policyFormat.generate "thunderbird-policies.json" { inherit (cfg) policies; };
> +      in
> +      lib.mkIf (cfg.policies != { }) { "thunderbird/policies/policies.json".source = "${policiesJSON}"; };
> +
> +    programs.thunderbird.policies = {
> +      DisableAppUpdate = true;

Ah sorry, I meant `true`. My bad.
