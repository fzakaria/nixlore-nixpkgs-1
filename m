From: "niklasmohrin" <niklasmohrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: Add wrapGAppsHook3
Date: Fri, 13 Sep 2024 20:17:48 +0000
Message-ID: <341222.rc1759447599@nixpkgs.nixlore.dev>
In-Reply-To: <341222.rc1756010171@nixpkgs.nixlore.dev>
References: <341222@nixpkgs.nixlore.dev> <341222.rc1756010171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341222#discussion_r1759447599
X-GitHub-Login: niklasmohrin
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

I am not sure I understand this change, the problem occurs exactly when a GUI is supposed to be displayed, but the program crashes. In fact, I tested with this change applied and it reverted to the broken behavior.

Can you explain why the no-gui version is expected to work so we can figure out what went wrong?
