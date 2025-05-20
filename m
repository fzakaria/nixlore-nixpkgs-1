From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lasuite-meet: init
Date: Tue, 20 May 2025 08:46:05 +0000
Message-ID: <407742.rc2097388428@nixpkgs.nixlore.dev>
In-Reply-To: <407742.rc2096322132@nixpkgs.nixlore.dev>
References: <407742@nixpkgs.nixlore.dev> <407742.rc2096322132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407742#discussion_r2097388428
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-meet.nix b/nixos/modules/services/web-apps/lasuite-meet.nix
> @@ -0,0 +1,443 @@
> [...]
> +
> +      keyFile = mkOption {
> +              type = lib.types.path;
> +      description = ''
> +        LiveKit key file holding one or multiple application secrets.
> +        Use `livekit-server generate-keys` to generate a random key name and secret.
> +
> +        The file should have the format `<keyname>: <secret>`.

What I'm trying to say is, it's probably not a good idea to describe it as if it's a custom format, when it's really YAML. `{"foo": "bar"}` will be just as valid here.
