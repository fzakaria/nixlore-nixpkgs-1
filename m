From: "basnijholt" <basnijholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper: 2.4.0 -> 2.5.0
Date: Sun, 29 Jun 2025 19:51:58 +0000
Message-ID: <417413.rc2173894640@nixpkgs.nixlore.dev>
In-Reply-To: <417413.rc2173893527@nixpkgs.nixlore.dev>
References: <417413@nixpkgs.nixlore.dev> <417413.rc2173893527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417413#discussion_r2173894640
X-GitHub-Login: basnijholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
> @@ -256,6 +280,13 @@ in
> [...]
>      in
>      mkIf (cfg.servers != { }) {
> +      assertions = mapAttrsToList (
> +        server: options: {
> +          assertion = options.useTransformers -> options.initialPromt == null;
> +          message = "wyoming-faster-whisper/${server}: Transformer models (`useTransformers`) do not currently support an `initialPrompt`.";
> +        }
> +      );

Is that all? IIRC I tried that and ran into another error and then gave up.
