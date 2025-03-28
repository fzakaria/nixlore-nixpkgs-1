From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Fri, 28 Mar 2025 21:57:43 +0000
Message-ID: <394041.rc2019468601@nixpkgs.nixlore.dev>
In-Reply-To: <394041.patch.064432a51969@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.patch.064432a51969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019468601
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgrest.nix b/nixos/modules/services/databases/postgrest.nix
> @@ -0,0 +1,258 @@
> [...]
> +        [ ];
> +
> +    systemd.services.postgrest = {
> +      description = "PostgREST";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      after = [
> +        "network.target"

`network.target` is reached when the network stack is _started_, so I'm not sure if that is what we need: https://systemd.io/NETWORK_ONLINE/
