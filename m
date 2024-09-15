From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Sun, 15 Sep 2024 19:09:46 +0000
Message-ID: <298944.rc1760275778@nixpkgs.nixlore.dev>
In-Reply-To: <298944.rc1538042329@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.rc1538042329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1760275778
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/firefox.nix b/pkgs/development/web/playwright/firefox.nix
> @@ -0,0 +1,51 @@
> [...]
> +}:
> +let
> +  suffix' = if suffix == "linux"
> +            then "ubuntu-22.04"
> +            else suffix;
> +in
> +stdenv.mkDerivation {
> +  name = "firefox";

Are you concern due to disk space usage? We are not building from src, we are downloading a pre-built binary and running patchelf on it. 

Would be nice to experiment with upstream browsers here, but as playwright is quite sensitive w.r.t. to browser versions (and at least historically they sometimes patched browsers iirc, don't know if they still do) i believe their binaries are a good default
