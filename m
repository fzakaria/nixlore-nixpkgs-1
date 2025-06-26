From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serenityos-emoji-font: init at 0-unstable-2025-05-31
Date: Thu, 26 Jun 2025 21:31:57 +0000
Message-ID: <407778.rc2170056442@nixpkgs.nixlore.dev>
In-Reply-To: <407778.patch.cc5baeb412d9@nixpkgs.nixlore.dev>
References: <407778@nixpkgs.nixlore.dev> <407778.patch.cc5baeb412d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407778#discussion_r2170056442
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serenityos-emoji-font/package.nix b/pkgs/by-name/se/serenityos-emoji-font/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +    mkdir -p $out/share/fonts/truetype
> +    cp build/SerenityOS-Emoji.ttf $out/share/fonts/truetype
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Using `with lib;` with `meta` is a deprecated idiom, please inline its usage.
```suggestion
  meta = {
```
