From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] station: 1.52.2 -> 3.3.0
Date: Tue, 20 May 2025 17:39:24 +0000
Message-ID: <408690.rc2098531979@nixpkgs.nixlore.dev>
In-Reply-To: <408690.patch.81705370cb59@nixpkgs.nixlore.dev>
References: <408690@nixpkgs.nixlore.dev> <408690.patch.81705370cb59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408690#discussion_r2098531979
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/station/package.nix b/pkgs/by-name/st/station/package.nix
> @@ -1,43 +1,53 @@
> [...]
> -    maintainers = [ ];
> +  passthru = {
> +    updateScript = writeScript "update.sh" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p curl gnugrep gnused nix-update
> +      version=$(curl -s https://api.github.com/repos/getstation/desktop-app/releases/latest | grep -oP '"tag_name": "\K(v?)(.*)(?=")' | sed 's/^v//')
> +      nix-update station --version "$version"
> +    '';

You can use `nix-update-script` with `--url` parameter
```suggestion
  updateScript = nix-update-script {
    extraArgs = [ "--url=https://github.com/getstation/desktop-app" ];
  };
```
