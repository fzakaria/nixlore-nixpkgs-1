From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ryzen-monitor-ng: excise (obsolete) binaries from upstream source
Date: Mon, 13 May 2024 09:42:19 +0000
Message-ID: <310507.rc1598180045@nixpkgs.nixlore.dev>
In-Reply-To: <310507.patch.6b987b797186@nixpkgs.nixlore.dev>
References: <310507@nixpkgs.nixlore.dev> <310507.patch.6b987b797186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310507#discussion_r1598180045
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryzen-monitor-ng/package.nix b/pkgs/by-name/ry/ryzen-monitor-ng/package.nix
> @@ -14,13 +14,14 @@ stdenv.mkDerivation {
> [...]
> -  ## Remove binaries committed into upstream repo
> +  # Upstream repo contains pre-compiled binaries and object files
> +  # that are out of date.
> +  # These need to be removed before build stage.
>    preBuild = ''
>      rm src/ryzen_monitor
> +    make clean
>    '';

I think this would be more cleanly done within `fetchFromGitHub`, so there are no ancient build artifacts hanging in the `src` derivation either:
```nix
src = fetchFromGitHub {
  owner = "plasmin";
  repo = "ryzen_monitor_ng";
  rev = "8b7854791d78de731a45ce7d30dd17983228b7b1";
  hash = "sha256-xdYNtXCbNy3/y5OAHZEi9KgPtwr1LTtLWAZC5DDCfmE=";
  postFetch = ''  # Remove pre-compiled binaries and object files from upstream repo
    rm "$out/src/ryzen_monitor"
    make -C "$out" clean
  '';
};
```
