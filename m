From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpnote: init at 1.23.9
Date: Mon, 11 Mar 2024 10:58:41 +0000
Message-ID: <294931.rc1519531849@nixpkgs.nixlore.dev>
In-Reply-To: <294931.patch.9b5f5844404f@nixpkgs.nixlore.dev>
References: <294931@nixpkgs.nixlore.dev> <294931.patch.9b5f5844404f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294931#discussion_r1519531849
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpnote/package.nix b/pkgs/by-name/tp/tpnote/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  passthru.tests.version = testers.testVersion { package = tpnote; };
> +
> +  # The `tpnote` crate has no unit tests. All tests are in `tpnote-lib`.
> +  checkType = "debug";
> +  cargoTestFlags = "--package tpnote-lib";
> +  doCheck = true;
> +
> +  meta = with lib; {

Consider removing `with lib;`, sorting meta attributes alphabetically and add `meta.mainProgram`.
