From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 21 Aug 2024 23:26:10 +0000
Message-ID: <331150.rc1725958031@nixpkgs.nixlore.dev>
In-Reply-To: <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1725958031
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -67,6 +73,25 @@ buildDotnetModule rec {
> [...]
> +        # Don't include upstream's 7zz binary; we use the nixpkgs version
> +        "NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR"
> +      ];
> +    in
> +    [
> +      # From https://github.com/Nexus-Mods/NexusMods.App/blob/v0.5.3/src/NexusMods.App/app.pupnet.conf#L38
> +      "--property:Version=${version}"
> +      "--property:TieredCompilation=true"

You'll also want the `ReadyToRun` flag here; it improves startup times, especially in something as JIT heavy at startup as NMA.
