From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: init
Date: Tue, 17 Jun 2025 21:05:27 +0000
Message-ID: <414337.rc2153169125@nixpkgs.nixlore.dev>
In-Reply-To: <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
References: <414337@nixpkgs.nixlore.dev> <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414337#discussion_r2153169125
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -0,0 +1,147 @@
> [...]
> +      '';
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        User = "newt";
> +        Group = "newt";
> +        StateDirectory = "newt";
> +        WorkingDirectory = "%S/newt";

I still doubt the need for all this. The only state file created by newt is `$HOME/.config/newt-client/config.json`. This could run as a fully dynamic user with a `RuntimeDirectory` instead.
