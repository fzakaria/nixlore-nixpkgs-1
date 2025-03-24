From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xdragon: rename -> dragon-drop (new pkg maintainer)
Date: Mon, 24 Mar 2025 13:18:48 +0000
Message-ID: <392171.rc2010166989@nixpkgs.nixlore.dev>
In-Reply-To: <392171.patch.97275788212e@nixpkgs.nixlore.dev>
References: <392171@nixpkgs.nixlore.dev> <392171.patch.97275788212e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392171#discussion_r2010166989
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragon-drop/package.nix b/pkgs/by-name/dr/dragon-drop/package.nix
> @@ -20,16 +20,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    meta = with lib; {
>      description = "Simple drag-and-drop source/sink for X or Wayland (called dragon in upstream)";
>      homepage = "https://github.com/mwh/dragon";
> -    license = licenses.gpl3;
> -    maintainers = with maintainers; [ das_j ];
> -    mainProgram = "xdragon";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [

```suggestion
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [
```
We can remove `with lib;` at the same time. See https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242
