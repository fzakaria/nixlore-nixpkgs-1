From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 3.0.3.2 -> 3.0.4
Date: Tue, 18 Mar 2025 18:29:22 +0000
Message-ID: <389337.rc2001732365@nixpkgs.nixlore.dev>
In-Reply-To: <389337.patch.4bbe5426caab@nixpkgs.nixlore.dev>
References: <389337@nixpkgs.nixlore.dev> <389337.patch.4bbe5426caab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389337#discussion_r2001732365
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
> @@ -51,9 +51,11 @@ let
>            --replace-fail /usr/bin /dev
>        '';
>  
> -    disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
> -      # uses /tmp/
> -      "testing/unit/test_cli_main.py::CommandlineTest::test_intermixed_args"

This actually had no effect.  `disabledTests` only works with test names.
