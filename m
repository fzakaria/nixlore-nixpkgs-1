From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Wed, 02 Apr 2025 08:43:19 +0000
Message-ID: <385040.rc2024362531@nixpkgs.nixlore.dev>
In-Reply-To: <385040.rc2024357640@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev> <385040.rc2024357640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#discussion_r2024362531
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -786,14 +786,12 @@ in
> [...]
> -  movim = discoverTests (import ./web-apps/movim { inherit handleTestOn; });
> +  movim = import ./web-apps/movim { inherit recurseIntoAttrs runTest; };
>    mpd = handleTest ./mpd.nix { };
>    mpv = handleTest ./mpv.nix { };
>    mtp = handleTest ./mtp.nix { };
>    multipass = handleTest ./multipass.nix { };
>    mumble = handleTest ./mumble.nix { };
> -  # Fails on aarch64-linux at the PDF creation step - need to debug this on an

Good catch but this did _not_ show up in my merge conflict resolution last night.
