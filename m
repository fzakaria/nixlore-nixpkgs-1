From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: init at 5.16.1
Date: Tue, 03 Sep 2024 06:32:39 +0000
Message-ID: <338744.rc1741500719@nixpkgs.nixlore.dev>
In-Reply-To: <338744.rc1741396569@nixpkgs.nixlore.dev>
References: <338744@nixpkgs.nixlore.dev> <338744.rc1741396569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338744#discussion_r1741500719
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-j67+T+2hHtzXAcbOnh3eihOYq0Fp6XxBV2Dxw/hsncg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    nodejs
> +    pnpm.configHook
> +    copyDesktopItems

I haven't checked thoroughly, but I think this is a hook that is called on postInstall.
If I delete this line, I won't get the desktop file in the output.
