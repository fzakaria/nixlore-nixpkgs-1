From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mlv-app: unbreak, modernize, 1.14 -> 1.15
Date: Tue, 22 Apr 2025 21:10:36 +0000
Message-ID: <400723.rc2054879487@nixpkgs.nixlore.dev>
In-Reply-To: <400723.patch.d9264f796b0b@nixpkgs.nixlore.dev>
References: <400723@nixpkgs.nixlore.dev> <400723.patch.d9264f796b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400723#discussion_r2054879487
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mlv-app/default.nix b/pkgs/applications/video/mlv-app/default.nix
> @@ -50,16 +51,22 @@ mkDerivation rec {
> [...]
> -  meta = with lib; {
> +  meta = {
>      description = "All in one MLV processing app that is pretty great";
>      homepage = "https://mlv.app";
> -    license = licenses.gpl3;
> +    downloadPage = "https://github.com/ilia3101/MLV-App";
> +    changelog = "https://github.com/ilia3101/MLV-App/releases/tag/QTv${finalAttrs.version}";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
