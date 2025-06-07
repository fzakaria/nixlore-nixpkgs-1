From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rofi-{emoji,rbw}: move to pkgs/by-name, update and remove some antipatterns
Date: Sat, 07 Jun 2025 11:39:41 +0000
Message-ID: <410737.rc2133769359@nixpkgs.nixlore.dev>
In-Reply-To: <410737.rc2133757022@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev> <410737.rc2133757022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737#discussion_r2133769359
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-emoji-wayland/package.nix b/pkgs/by-name/ro/rofi-emoji-wayland/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  wl-clipboard,
> +  wtype,
> +}:
> +
> +(rofi-emoji.override {
> +  rofi-unwrapped = rofi-wayland-unwrapped;
> +  xclip = wl-clipboard;
> +  xdotool = wtype;

I see, that one looks weird. But I still don't wanna wrap both X11 and Wayland progs together.

Anyway, I came up with using aliases in the build recipe (will submit later, computer is a bit out of reach rn) for a bit better readability:
```nix
# rofi-emoji/package.nix

{
  # ...
  xdotool,
  virtualKeyboardProvider ? xdotool,
  xclip,
  clipboardProvider ? xclip,
}:
# and then add `virtualKeyboarrProvider` and `clipboardProvider` aliases to the wrapper args
```
```nix
# rofi-emoji-wayland/package.nix

rofi-emoji.override {
  clipboardProvider = wl-clipboard; 
  virtualKeyboardProvider = wtype;
}
# ...
```

What do you think?
