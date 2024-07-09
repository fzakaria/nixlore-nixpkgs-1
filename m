From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jitsi-meet: prefer 'serviceConfig' over 'chmod'/'chown'
Date: Tue, 09 Jul 2024 20:55:20 +0000
Message-ID: <325637.rc1671229743@nixpkgs.nixlore.dev>
In-Reply-To: <325637.patch.16eb9ced4ec5@nixpkgs.nixlore.dev>
References: <325637@nixpkgs.nixlore.dev> <325637.patch.16eb9ced4ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325637#discussion_r1671229743
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -398,30 +398,29 @@ in
> [...]
>          echo "JIGASI_COMPONENT_SECRET=$(cat jigasi-component-secret)" >> secrets-env
> -        chown root:jitsi-meet secrets-env
> -        chmod 640 secrets-env
>        ''
>        + optionalString cfg.prosody.enable ''
>          # generate self-signed certificates
> -        if [ ! -f /var/lib/jitsi-meet.crt ]; then
> +        if [ ! -f /var/lib/jitsi-meet/jitsi-meet.crt ]; then

Someone please approve this change.
