From: "basnijholt" <basnijholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper: 2.4.0 -> 2.5.0
Date: Sat, 28 Jun 2025 16:51:05 +0000
Message-ID: <417413.rc2173423957@nixpkgs.nixlore.dev>
In-Reply-To: <417413.patch.f495eb597f27@nixpkgs.nixlore.dev>
References: <417413@nixpkgs.nixlore.dev> <417413.patch.f495eb597f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417413#discussion_r2173423957
X-GitHub-Login: basnijholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
> @@ -256,6 +280,13 @@ in
>          ;
>      in
>      mkIf (cfg.servers != { }) {
> +      assertions = mapAttrsToList (
> +        server: options: {
> +          assertion = options.useTransformers -> options.initialPromt == null;

There is a typo here. `initialPromt`. Seems to break the pkg.
