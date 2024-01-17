From: "xbz-24" <xbz-24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Wed, 17 Jan 2024 20:22:23 +0000
Message-ID: <281320.rc1456436285@nixpkgs.nixlore.dev>
In-Reply-To: <281320.rc1455864539@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev> <281320.rc1455864539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#discussion_r1456436285
X-GitHub-Login: xbz-24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpp/package.nix b/pkgs/by-name/dp/dpp/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-BJMg3MLSfb9x/2lPHITeI3SWwW1OZVUUMVltTWUcw9I=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ] ++ lib.optional (stdenv.hostPlatform.isLinux) autoPatchelfHook;

also with all the changes made I will be much more comfortable to just support x86_64 and other day support darwin
 I will add this instead "platforms = [ "x86_64-linux" ];"
