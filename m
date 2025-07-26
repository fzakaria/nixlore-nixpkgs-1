From: "rwxae" <rwxae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_exodus_25.9.2_=E2=86=92_25.13.6?=
Date: Sat, 26 Jul 2025 16:13:04 +0000
Message-ID: <400985.c3122103920@nixpkgs.nixlore.dev>
In-Reply-To: <400985@nixpkgs.nixlore.dev>
References: <400985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400985#issuecomment-3122103920
X-GitHub-Login: rwxae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to install the latest version using `overrideAttrs`. Also, I fixed an issue that caused the application to not launch as desktop entry. The problem was in the wrong pattern for `substituteInPlace`. Another issue was the lack of icon. Looks like Exodus does not have one, so I installed it using their favicons. See the code below.
I hope someone will find the time to create a pull request based on my changes. Thank you

P.S. I am very newbie in Nix world, so do not blindly copy-paste my code.

```nix
let
  exodusIcon = pkgs.fetchurl {
    url = "https://www.exodus.com/img/favicons/apple-icon-180x180.png?v=3";
    hash = "sha256-EhQijy+gw+hPLeH+LkBF5RdaF+9WZ4/3/YNLZNLRri4=";
  };
  patchedExodus = pkgs.exodus.overrideAttrs (
    finalAttrs: previousAttrs: {
      version = "25.28.4";
      src = pkgs.requireFile {
        name = "exodus-linux-x64-${finalAttrs.version}.zip";
        url = "https://downloads.exodus.com/releases/exodus-linux-x64-${finalAttrs.version}.zip";
        hash = "sha256-AGeFsMHSywC32iaIGI9/VY2YC3gR5bHu33rOWJlyFFM=";
      };
      installPhase = ''
        mkdir -p $out/bin $out/share/applications
        cp -r . $out
        ln -s $out/Exodus $out/bin/Exodus
        ln -s $out/bin/Exodus $out/bin/exodus
        ln -s $out/exodus.desktop $out/share/applications
        substituteInPlace $out/share/applications/exodus.desktop \
              --replace 'Exec=bash -c "cd \\`dirname %k\\` && ./Exodus %u"' "Exec=Exodus %u"
        printf '\nIcon=exodus' >> $out/share/applications/exodus.desktop
        install -Dm444 ${exodusIcon} $out/share/pixmaps/exodus.png
      '';
    }
  );
in
{
  home.packages = [ patchedExodus ];
}
```

![Launching Exodus using Rofi](https://github.com/user-attachments/assets/a792f0a3-5772-4de2-b11d-df463b73f5b2)
