From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningstream: init at 0.4.3
Date: Tue, 04 Mar 2025 10:57:17 +0000
Message-ID: <385065.rc1979174050@nixpkgs.nixlore.dev>
In-Reply-To: <385065.rc1977514987@nixpkgs.nixlore.dev>
References: <385065@nixpkgs.nixlore.dev> <385065.rc1977514987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385065#discussion_r1979174050
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightningstream/package.nix b/pkgs/by-name/li/lightningstream/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "version";
> +
> +  # Dummy config file is currently required to generate completions. This may be fixed
> +  # upstream; see https://github.com/PowerDNS/lightningstream/issues/85
> +  postInstall = ''

IDK if it should be resolved - I think your initial point still stands that this wouldn't work when cross compiling!

Seems like we should at least guard the completion install with `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)`? Which in the worse case means cross-compiled packages don't include completions but at least aren't broken... thoughts?
