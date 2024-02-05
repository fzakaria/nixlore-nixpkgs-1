From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 16:58:34 +0000
Message-ID: <286522.rc1478582383@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478514039@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478514039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478582383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma6.nix b/nixos/modules/services/x11/desktop-managers/plasma6.nix
> @@ -0,0 +1,264 @@
> [...]
> +
> +    security.pam.services = {
> +      # FIXME: needs to use Qt6 kwallet somehow
> +      # login.enableKwallet = true;
> +      # kde.enableKwallet = true;
> +      kde = {};
> +      # FIXME: do these actually work? https://invent.kde.org/plasma/kscreenlocker/-/merge_requests/163
> +      kde-fingerprint.fprintAuth = true;

I am not sure what it uses in the back but maybe we can depend on services.fprintd.enable or something similar?
