From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: declare ignore patterns (resolves #268282)
Date: Tue, 21 Oct 2025 09:47:31 +0000
Message-ID: <353770.rc2447527083@nixpkgs.nixlore.dev>
In-Reply-To: <353770.rc2429856961@nixpkgs.nixlore.dev>
References: <353770@nixpkgs.nixlore.dev> <353770.rc2429856961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353770#discussion_r2447527083
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -649,6 +658,23 @@ in
> [...]
> +                      ignorePatterns = mkOption {
> +                        type = types.nullOr (types.listOf types.str);
> +                        default = null;
> +                        description = ''
> +                          Syncthing can be configured to ignore certain files in a folder using ignore patterns.
> +                          Enter them as a list of strings, one string per line.
> +                          Patterns set using the WebUI will be overridden if you define this option.
> +                          If you want to override the ignore patterns to be empty, use `ignorePatterns = []`.

Yea this phrasing is pretty good. Please write this instead and I think this should be good to go.
