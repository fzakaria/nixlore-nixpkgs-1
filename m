From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: Add wrapGAppsHook3
Date: Thu, 12 Sep 2024 02:39:01 +0000
Message-ID: <341222.rc1756010171@nixpkgs.nixlore.dev>
In-Reply-To: <341222.patch.d961443de7de@nixpkgs.nixlore.dev>
References: <341222@nixpkgs.nixlore.dev> <341222.patch.d961443de7de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341222#discussion_r1756010171
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -95,7 +96,14 @@ in stdenv'.mkDerivation (finalAttrs: {
> [...]
> +  preFixup = ''
> +    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  dontWrapGApps = true;
> +
>    nativeBuildInputs = [
> +    wrapGAppsHook

```suggestion
    wrapGAppsNoGuiHook
```
