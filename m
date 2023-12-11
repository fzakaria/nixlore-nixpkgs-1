From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 11 Dec 2023 16:16:13 +0000
Message-ID: <272380.rc1422747506@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1422482943@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1422482943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1422747506
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -147,4 +147,43 @@ rec {
> [...]
> +        (makeSetupHook { name = "gradle-setup-hook"; } (concatTextFile {
> +          name = "setup-hook.sh";
> +          files = [
> +            (mitm-cache.setupHook)
> +            (substituteAll {
> +              src = /${build-support}/setup-hook.sh;
> +              # jdk used for keytool
> +              inherit jdk;

True, that seems like a good solution
