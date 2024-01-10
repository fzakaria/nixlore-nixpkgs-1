From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDartApplication: Allow reading pubspec.lock with IFD
Date: Wed, 10 Jan 2024 13:59:48 +0000
Message-ID: <280003.rc1447424744@nixpkgs.nixlore.dev>
In-Reply-To: <280003.patch.a2cbeb19b4bb@nixpkgs.nixlore.dev>
References: <280003@nixpkgs.nixlore.dev> <280003.patch.a2cbeb19b4bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280003#discussion_r1447424744
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
> @@ -11,6 +11,18 @@ If you are packaging a Flutter desktop application, use [`buildFlutterApplicatio
>  `pubspecLock` is the parsed pubspec.lock file. pub2nix uses this to download required packages.
>  This can be converted to JSON from YAML with something like `yq . pubspec.lock`, and then read by Nix.
>  
> +Alternatively, `autoPubspecLock` can be used instead, and set to a path to a regular `pubspec.lock` file. This relies on import-from-derivation, and is not permitted in Nixpkgs, but can be useful at other times.
> +
> +::: {.warning}
> +When using `autoPubspecLock` with a local source directory, make sure to use a
> +concatenation operator (e.g. `autoPubspecLock = ${src} + "/pubspec.lock";`), and

I think this is supposed to be `autoPubspecLock = src + "/pubspec.lock";`.

Nix gives an error if you do ${...} outside of a string
