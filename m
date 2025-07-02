From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.*: replace version checks
Date: Wed, 02 Jul 2025 18:32:25 +0000
Message-ID: <421842.rc2180736536@nixpkgs.nixlore.dev>
In-Reply-To: <421842.patch.f5ce1684fa81@nixpkgs.nixlore.dev>
References: <421842@nixpkgs.nixlore.dev> <421842.patch.f5ce1684fa81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421842#discussion_r2180736536
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -16,27 +16,31 @@ lib.makeScope newScope (
> [...]
> +                runCommand "test-load-${final.pname}" { } ''
> +                  touch $out
> +                  ${nu} -n -c "plugin add --plugin-config $out ${plugin}"
> +                  ${nu} -n -c "plugin use --plugin-config $out ${plugin}"
> +                '';
> +              versionCheck = testers.testVersion {
> +                package = withChecks;
> +                command = "${withChecks.meta.mainProgram} --help";

You should use `lib.getExe` here too I think.
