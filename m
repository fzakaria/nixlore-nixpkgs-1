From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.stupidartnet: init at 1.4.0, ledfx: 2.0.86 -> 2.0.89
Date: Tue, 23 Jan 2024 18:33:55 +0000
Message-ID: <282874.rc1463805082@nixpkgs.nixlore.dev>
In-Reply-To: <282874.rc1461758527@nixpkgs.nixlore.dev>
References: <282874@nixpkgs.nixlore.dev> <282874.rc1461758527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282874#discussion_r1463805082
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ledfx/default.nix b/pkgs/applications/audio/ledfx/default.nix
> @@ -5,32 +5,34 @@
> [...]
> -      --replace "'rpi-ws281x>=4.3.0; platform_system == \"Linux\"'," "" \
> -      --replace "sentry-sdk==1.38.0" "sentry-sdk" \
> -      --replace "~=" ">="
> -  '';
> +  pythonRelaxDeps = true;
> +
> +  pythonRemoveDeps = [
> +     # not packaged

Thanks, fixed.
