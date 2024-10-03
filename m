From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:33:03 +0000
Message-ID: <346043.rc1786940871@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786940871
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1265,295 +788,78 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
> -            # Rewrap binutils so it uses the rebuilt Libsystem.
> -            binutils =
> -              superDarwin.binutils.override {
> -                inherit (prevStage) expand-response-params;
> -                libc = selfDarwin.Libsystem;
> -              }
> +            darwin = super.darwin.overrideScope (
> +              selfDarwin: superDarwin:

See above.
