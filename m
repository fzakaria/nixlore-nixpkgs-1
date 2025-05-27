From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-go: init at 0-unstable-2025-05-23
Date: Tue, 27 May 2025 01:37:25 +0000
Message-ID: <410902.rc2107990102@nixpkgs.nixlore.dev>
In-Reply-To: <410902.rc2107780672@nixpkgs.nixlore.dev>
References: <410902@nixpkgs.nixlore.dev> <410902.rc2107780672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410902#discussion_r2107990102
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "cmd/tsgo"
> +  ];
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    version="$("$out/bin/tsgo" --version)"

Thanks for the suggestion regarding `passthru.tests`. I understand why you might think this check could be moved there. However, I've intentionally placed this version check directly within the build process, similar in purpose to `versionCheckHook`.

https://github.com/NixOS/nixpkgs/blob/72c20f45c51d784e8d9f5473f70a08b97aa63d96/doc/stdenv/passthru.chapter.md?plain=1#L77-L93
https://github.com/NixOS/nixpkgs/blob/72c20f45c51d784e8d9f5473f70a08b97aa63d96/doc/hooks/versionCheckHook.section.md?plain=1#L3

My aim is to fail the build itself if even these very basic features are broken.

The crucial point is that `passthru.tests` doesn't block the build even if a test fails. This can lead to a misleading "almost passed" state. For example, in the recent TypeScript PR (https://github.com/NixOS/nixpkgs/pull/398716), the update failed because `lib/tsc` was missing, making it completely unusable, yet the `typescript` package still showed a "build succeeded" state.

Furthermore, while the `r-ryantm bot` provides us with full test results for its automated PRs, the situation is different for PRs from human contributors. Unless explicitly clarified in the PR description, the results of such basic functionality checks can remain unclear.
