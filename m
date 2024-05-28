From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 28 May 2024 22:12:49 +0000
Message-ID: <268378.rc1617945732@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1617945732
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/fetch-model.nix b/pkgs/by-name/co/comfyui/fetch-model.nix
> @@ -0,0 +1,61 @@
> [...]
> +      # The closest thing to documentation for curlOptsList that I've found:
> +      # https://github.com/NixOS/nixpkgs/issues/41820#issuecomment-396120262
> +      # This seemed to work at some point but curl can no longer read the file
> +      # (but no reason is given).  This is when given world readable
> +      # permissions too.
> +      curlOptsList = [
> +        "--header" "@${bearerFile}"
> +        "--location"

I didn't find any usages of `bearerFile`. Could you elaborate on its purpose too? Also note that if this is some kind of a secret you probably don't want it to go through the nix store
