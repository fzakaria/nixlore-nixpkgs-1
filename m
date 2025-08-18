From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Mon, 18 Aug 2025 23:11:34 +0000
Message-ID: <425219.rc2283681218@nixpkgs.nixlore.dev>
In-Reply-To: <425219.rc2281487788@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev> <425219.rc2281487788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#discussion_r2283681218
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -126,58 +153,17 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +      pyqt6
> +      pyqt6-sip
> +      pyqt6-webengine
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      AVKit
> +      CoreAudio
> +    ];

I tested my suggestion locally, but it fails on `aarch64-darwin` with:
```
  × No solution found when resolving dependencies:
  ╰─▶ Because pyqt6-webengine==6.8.0 has no wheels with a matching platform
      tag (e.g., `macosx_15_0_arm64`) and only pyqt6-webengine==6.8.0 is
      available, we can conclude that pyqt6-webengine==6.8.0 cannot be used.
      And because aqt==25.7.5 depends on pyqt6-webengine==6.8.0, we can
      conclude that aqt==25.7.5 cannot be used.
      And because only aqt==25.7.5 is available and you require aqt, we can
      conclude that your requirements are unsatisfiable.

      hint: Wheels are available for `pyqt6-webengine` (v6.8.0) on the
      following platform: `macosx_11_3_arm64`
DEBUG Released lock at `./out/pyenv/.lock`
```
Also, it fails to evaluate as is:
```
error:
       … while evaluating the attribute 'drvPath'
         at /home/gaetan/nix/nixpkgs/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'AVKit'
       at /home/gaetan/nix/nixpkgs/pkgs/games/anki/default.nix:164:7:
          163|     ++ lib.optionals stdenv.hostPlatform.isDarwin [
          164|       AVKit
             |       ^
          165|       CoreAudio
```
