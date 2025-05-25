From: "brandishcode" <brandishcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Sun, 25 May 2025 13:50:24 +0000
Message-ID: <410796.c2907839374@nixpkgs.nixlore.dev>
In-Reply-To: <410796@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#issuecomment-2907839374
X-GitHub-Login: brandishcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@axelkar 

I am still new in nix, how do I actually test my package (right now I can confirm the changes by doing it locally by overriding `ranger` in my configuration). I tried `nix-build -A ranger --arg rangerGit true` but no luck, the version that gets created under `result` is still `1.9.4`.

_My nixos configuration for ranger_
```nix
{
  programs.ranger = {
    enable = true;
    package = pkgs.ranger.overrideAttrs (old: {
      src = pkgs.fetchFromGitHub {
        owner = "ranger";
        repo = "ranger";
        # url = "https://github.com/ranger/ranger";
        rev = "b00f923911090204139c9e19ba42e9d80aa0889f";
        hash = "sha256-ksWlopkqD/98hwVspIRIEGCN/L/OuVlVyXftfza4LhI=";
      };

      preConfigure = old.preConfigure + ''
        substituteInPlace ranger/data/scope.sh \
          --replace "# video/*)" "video/*)" \
          --replace "#     # Get frame 10% into video" "    # Get frame 10% into video" \
          --replace "#     ffmpegthumbnailer -i \"\''${FILE_PATH}\" -o \"\''${IMAGE_CACHE_PATH}\" -s 0 && exit 6" \
              '    ffmpegthumbnailer -i "''${FILE_PATH}" -o "''${IMAGE_CACHE_PATH}" -s 0 && exit 6
                    exit 1;;'
      '';
    });
    extraConfig = ''
      set preview_images_method sixel
      set use_preview_script true
    '';
    extraPackages = with pkgs; [ ffmpegthumbnailer ];
  };
}
```
