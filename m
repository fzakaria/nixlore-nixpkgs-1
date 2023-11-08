From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: adopt and refactor
Date: Wed, 08 Nov 2023 15:05:20 +0000
Message-ID: <266279.rc1386770271@nixpkgs.nixlore.dev>
In-Reply-To: <266279.patch.4cebaed461fd@nixpkgs.nixlore.dev>
References: <266279@nixpkgs.nixlore.dev> <266279.patch.4cebaed461fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266279#discussion_r1386770271
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worker/package.nix b/pkgs/by-name/wo/worker/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      files easy with full keyboard control, also assisting in finding files and
> +      directories by using history of accessed directories, live filtering, and
> +      access to commands by using the keyboard.
> +    '';
> +    license = with lib.licenses; [ gpl2Plus ];
> +    mainProgram = "worker";
> +    maintainers = with lib.maintainers; [ AndersonTorres ];
> +    inherit (libX11.meta) platforms;

I don't think we need to explicitly declare platforms here. If libX11 doesn't work, it will fail the eval anyways because we depend on it.
