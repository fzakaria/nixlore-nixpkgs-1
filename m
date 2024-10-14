From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Mon, 14 Oct 2024 15:57:16 +0000
Message-ID: <348396.rc1799758621@nixpkgs.nixlore.dev>
In-Reply-To: <348396.patch.72dd22a02df8@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev> <348396.patch.72dd22a02df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#discussion_r1799758621
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
> @@ -341,25 +341,66 @@ in {
>            '' }
>            chmod 640 ${runConfig}
>          '';
> -        serviceConfig = {
> +        serviceConfig = rec {

Perhaps this could include a list of `IPAddressDeny=` directives containing local addresses (like taken from https://github.com/NixOS/nixpkgs/blob/386647bebf6b1430c783790a513a51769f478252/nixos/modules/services/matrix/synapse.nix#L706-L724)
