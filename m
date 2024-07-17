From: "dio-rz" <dio-rz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `google-fonts` breaks Noto Color Emoji in Kitty
Date: Wed, 17 Jul 2024 07:31:04 +0000
Message-ID: <327846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327846
X-GitHub-Login: dio-rz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The installation of the package `google-fonts` breaks emoji usage via the Noto Color Emoji font in Kitty.

### Steps To Reproduce
Steps to reproduce the behavior using home-manager:
1.  In `home.nix`
    ```nix
      fonts = {
        fontconfig = {
          enable = true;
          defaultFonts.emoji = [
            "Noto Color Emoji"
          ];
          defaultFonts.monospace = [ "Noto Sans Mono" ];
          defaultFonts.sansSerif = [ "Noto Sans" ];
          defaultFonts.serif = [ "Noto Serif" ];
        };
      };
    ```
    and add `google-fonts` in your installed packages. 

2. After make a home switch, launch `kitty --debug-font-fallback` and copy paste any emoji from the web. You will get an ending message like this one:
    ```txt
    [17,334] U+1f603 emoji_presentation Face(family=Noto Color Emoji, style=Regular, ps_name=NotoColorEmoji,
    path=/nix/store/i2pl6gqpiflr96xdpmjp6d9nfiwnfxqh-home-manager-path/share/fonts/truetype/NotoColorEmoji-Regular.ttf, 
    ttc_index=0, variation_index=0x0 is_scalable=True, has_color=True, ascender=950, descender=-250, height=1200, 
    underline_position=-102, underline_thickness=51, strikethrough_position=307, strikethrough_thickness=51)
    fast_data_types.FreeTypeError: Failed to load glyph_index=2273 load_type=1048580, with error: bad argument
    ```
    And your pasted emoji will look like this
    ![image](https://github.com/user-attachments/assets/23596d28-d0f8-4c4f-843b-d7cff029e856)
    (Yes, you can't see it.)

3. Now,  remove `google-fonts` from your packages, and install `noto-fonts-color-emoji` and `noto-fonts`. Make the home switch, and launch again `kitty --debug-font-fallback`. Copy-paste the emoji, and now the emoji is visible and works as expected. What is more, you can see in the ending logs something like this:
    ```txt
    [16,337] U+1f603 emoji_presentation Face(family=Noto Color Emoji, style=Regular, ps_name=NotoColorEmoji,
    path=/nix/store/66csfydaq6jq4izmb66whh0lmz39ljs4-home-manager-path/share/fonts/noto/NotoColorEmoji.ttf,
     ttc_index=0, variation_index=0x0 is_scalable=False, has_color=True, ascender=0, descender=0, height=0,
     underline_position=0, underline_thickness=0, strikethrough_position=530, strikethrough_thickness=102)
    ```

*Please notice the differences between the font used (NotoColorEmoji vs NotoColorEmoji-Regular), as well as the parameters used on each one.*

### Expected behavior
Install `google-fonts` shouldn't break emoji usage.

### Additional context
**Workarounds:**

1. If you don't need the `google-fonts` package, just use the configuration on the step 3.
2. If you need the `google-fonts` package, then add 
      ```nix
      # in the fonts atrset
      defaultFonts.emoji = [
        "JoyPixels"
        "Noto Color Emoji"
      ];
      ```
      ```nix
      # in your home.nix
      nixpkgs.config.allowUnfreePredicate =
        pkg:
        builtins.elem (lib.getName pkg) [
          "joypixels"
        ];
      nixpkgs.config.joypixels.acceptLicense = true;
      ```

**Warning:** 
In some cases (I'm not sure when/why), even having the correct configuration (step 3), you can end with emojis looking like this:

![image](https://github.com/user-attachments/assets/55adbf7a-b49c-4dfa-b8d3-1e8d4afb94b8). 

Try using the command `fc-cache -f` and check everything is working again with `kitty --debug-font-fallback`.


**Possibly related:**

https://github.com/NixOS/nixpkgs/issues/225541 and https://github.com/NixOS/nixpkgs/issues/230895

### Notify maintainers
@manveru 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.11 (Vicuna), 24.11.20240613.e9ee548`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/qqwr649pc0qprc9lw2fmdsi1km6p7q2h-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327846
