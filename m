From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: init at 5.2.1
Date: Thu, 16 May 2024 15:52:01 +0000
Message-ID: <311654.rc1603638448@nixpkgs.nixlore.dev>
In-Reply-To: <311654.patch.589979573f16@nixpkgs.nixlore.dev>
References: <311654@nixpkgs.nixlore.dev> <311654.patch.589979573f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311654#discussion_r1603638448
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatzone-desktop/package.nix b/pkgs/by-name/ch/chatzone-desktop/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
https://github.com/NixOS/nixpkgs/issues/292468
