From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semaphoreui: init at v2.19.17
Date: Sun, 06 Jul 2025 19:50:05 +0000
Message-ID: <422896.rc2188541882@nixpkgs.nixlore.dev>
In-Reply-To: <422896.patch.5339861e9e89@nixpkgs.nixlore.dev>
References: <422896@nixpkgs.nixlore.dev> <422896.patch.5339861e9e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422896#discussion_r2188541882
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/semaphoreui/package.nix b/pkgs/by-name/se/semaphoreui/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  platform =
> +    platformInfo.${stdenv.hostPlatform.system}
> +      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +
> +in
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
