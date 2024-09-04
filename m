From: "rypervenche" <rypervenche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: imagemagic "label" option doesn't produce text
Date: Wed, 04 Sep 2024 03:39:28 +0000
Message-ID: <337834.c2327850389@nixpkgs.nixlore.dev>
In-Reply-To: <337834@nixpkgs.nixlore.dev>
References: <337834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337834#issuecomment-2327850389
X-GitHub-Login: rypervenche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the following:
```
fonts.packages = with pkgs; [
  noto-fonts
  noto-fonts-cjk
  noto-fonts-emoji
  liberation_ttf
  sarasa-gothic
];
```

I followed the fonts page on wiki.nixos.org and changed it to this, however it did not fix it.
```
fonts = {
  enableDefaultPackages = true;
  packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk
    noto-fonts-emoji
    liberation_ttf
    sarasa-gothic
  ];
  fontconfig = {
    defaultFonts = {
      serif = [ "DejaVu Sans" "Sarasa Gothic TC" ];
      sansSerif = [ "DejaVu Serif" "Sarasa Gothic TC" ];
      monospace = [ "DejaVu Sans Mono" "Sarasa Mono TC" ];
    };
  };
};
```
Here is the output of: `magick -debug "All" label:"Test" output.png`
[magick-debug.log](https://github.com/user-attachments/files/16860467/magick-debug.log)

Please let me know if there is any other information that I can provide you with to help with this. Thanks.
