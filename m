From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dolphin-emu[-primehack]: cleanup, move to by-name
Date: Mon, 17 Mar 2025 21:29:43 +0000
Message-ID: <390208.rc1999700884@nixpkgs.nixlore.dev>
In-Reply-To: <390208.rc1997870469@nixpkgs.nixlore.dev>
References: <390208@nixpkgs.nixlore.dev> <390208.rc1997870469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390208#discussion_r1999700884
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
> @@ -149,21 +153,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      '';
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/dolphin-emu-nogui";
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;

Tripping this check for stable releases is generally not an issue.
But imagine you're overriding the package to use a special git revision or fork: that 30-minute setupback you'd get if you forget to also update `version` will give you a sour aftertaste. `passthru.tests` do get built by ofborg on every version bump, which is generally when you care about it
