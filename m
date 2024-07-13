From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: add darwin support
Date: Sat, 13 Jul 2024 14:47:26 +0000
Message-ID: <313973.rc1676837582@nixpkgs.nixlore.dev>
In-Reply-To: <313973.patch.b14eba68e5ef@nixpkgs.nixlore.dev>
References: <313973@nixpkgs.nixlore.dev> <313973.patch.b14eba68e5ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313973#discussion_r1676837582
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -31,7 +34,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  nativeBuildInputs = [ yarn fixup-yarn-lock nodejs copyDesktopItems makeWrapper ];
> +  nativeBuildInputs = [
> +    yarn
> +    fixup-yarn-lock
> +    nodejs
> +    makeWrapper
> +  ] ++ lib.optionals (!stdenv.isDarwin) [

```suggestion
  ] ++ lib.optionals (stdenv.isLinux) [
```

Be explicit about Linux
