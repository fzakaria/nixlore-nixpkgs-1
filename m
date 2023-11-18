From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Sat, 18 Nov 2023 18:30:46 +0000
Message-ID: <265771.rc1398253016@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1398253016
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,190 @@
> [...]
> -    runHook postInstall
> +  # This sed script changes tauri.conf.json file in three ways:
> +  # 1. It changes the "beforeBuildCommand" field from "pnpm build" to an empty string.
> +  #    This is useful to disable the pre-build command that runs.
> +  # 2. It updates the "distDir" field from "https://discord.com/app" to "src".
> +  #    This is to change the distribution directory from a URL to src.
> +  # 3. It removes any lines containing the string "updater*".
> +  #    This is used for patching out the updater.

This is redundant and can now be dropped. This was proposed in my prior review. Reading the review feedback in full will save both you and the reviewer time in the future ;)

```suggestion
```
