From: "wangxiaoerYah" <wangxiaoerYah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Thu, 09 May 2024 04:57:31 +0000
Message-ID: <310156.rc1594963793@nixpkgs.nixlore.dev>
In-Reply-To: <310156.rc1594947842@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.rc1594947842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1594963793
X-GitHub-Login: wangxiaoerYah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://www.halo.run";
> +    description = "Self-hosted dynamic blogging program";
> +    maintainers = with lib.maintainers; [ yah ];
> +    license = lib.licenses.gpl3;
> +    platforms = [ "aarch64-linux" "x86_64-linux" ];
> +    broken = (stdenv.buildPlatform != stdenv.hostPlatform);

Well, this comes from other package examples, which limit the platforms that can be built. Because jre-bin only supports linux arm and x64, I added it to the method of installing other packages. Is it unnecessary? As long as platforms specifies the architecture, no additional judgment is required, right?
