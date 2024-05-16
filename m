From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add thunderbird policies
Date: Thu, 16 May 2024 13:46:28 +0000
Message-ID: <311669.rc1603387338@nixpkgs.nixlore.dev>
In-Reply-To: <311669.rc1602744171@nixpkgs.nixlore.dev>
References: <311669@nixpkgs.nixlore.dev> <311669.rc1602744171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311669#discussion_r1603387338
X-GitHub-Login: nydragon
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

https://github.com/NixOS/nixpkgs/blob/cab94ab46e676b5c6aaf98ad602d9b8ed14191dd/nixos/modules/programs/firefox.nix#L284C1-L287C7

Firefox has the same approach
