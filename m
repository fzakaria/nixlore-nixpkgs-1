From: "MiaFoxcat" <MiaFoxcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/outline: add discord auth
Date: Thu, 10 Jul 2025 10:13:05 +0000
Message-ID: <422943.rc2197243195@nixpkgs.nixlore.dev>
In-Reply-To: <422943.rc2188462998@nixpkgs.nixlore.dev>
References: <422943@nixpkgs.nixlore.dev> <422943.rc2188462998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422943#discussion_r2197243195
X-GitHub-Login: MiaFoxcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -287,6 +287,43 @@ in
> [...]
> +        To configure Discord auth, you'll need to create an application at
> +        https://discord.com/developers/applications/
> +
> +        See https://docs.getoutline.com/s/hosting/doc/discord-g4JdWFFub6
> +        for details on setting up your Discord app.
> +      '';
> +      default = null;
> +      type = lib.types.nullOr (

I'm gonna go with leaving it as null - if it wasn't, I'd have to make the `clientId` and `clientSecretFile` fields nullable, and I'd prefer them to be either none or both, just like it is in the rest of the file.
