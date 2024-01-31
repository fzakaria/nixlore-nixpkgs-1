From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste64: add package
Date: Wed, 31 Jan 2024 15:36:28 +0000
Message-ID: <285232.rc1473036877@nixpkgs.nixlore.dev>
In-Reply-To: <285232.patch.8c7473767839@nixpkgs.nixlore.dev>
References: <285232@nixpkgs.nixlore.dev> <285232.patch.8c7473767839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285232#discussion_r1473036877
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  postFixup = ''
> +    cp -r $src/Content $out/lib/$pname/
> +  '';
> +
> +  meta = {
> +    license = with lib.licenses; [ unfree mit ];
> +    platforms = lib.platforms.linux;

Does the game support non-x64 architectures? Maybe this should be `[ "x86_64-linux" ]`. The [project file][1] only lists x64 as a supported platform. Maybe this will change in the future, since [macOS support is planned][2].

See also: ExOK/Celeste64#23

[1]: https://github.com/ExOK/Celeste64/blob/62417823a30582e8561075fe0f7d4b398aedc353/Celeste64.csproj#L12
[2]: https://mastodon.exok.com/@EXOK/111842053371358280
