From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 16:24:36 +0000
Message-ID: <312268.c2125220815@nixpkgs.nixlore.dev>
In-Reply-To: <312268@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#issuecomment-2125220815
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest progress:

Case: not providing font packages to steam FHSenv

NixOS config:
```nix
  fonts = {
    packages = with pkgs; [
      sarasa-gothic
      (nerdfonts.override { fonts = [ "JetBrainsMono" ]; })
      source-han-serif
      source-han-sans
      noto-fonts-emoji
      shanggu-fonts
    ];

    fontconfig = {
      defaultFonts = {
        emoji = [
          "JetBrainsMono Nerd Font"
          "Noto Color Emoji"
        ];
        monospace = [
          "Sarasa Mono SC"
          "JetBrainsMono Nerd Font Mono"
        ];
        sansSerif = [ "Sarasa Gothic SC" ];
        serif = [ "Source Han Serif SC" ];
      };
      cache32Bit = true;
    };
  };
```
Extra fontconfig:
```
  fonts.fontconfig.localConf = ''
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
  <description>Load local customization file</description>
	<!-- Load local system customization file -->
	<match>
	    <test name="prgname" compare="contains" ignore-blanks="true">
		    <string>steam</string>
    	</test>
		<test name="family" compare="eq">
			<string>Arial</string>
		</test>
		<edit binding="same" mode="prepend" name="family">
			<string>sans-serif</string>
		</edit>
 	</match>
</fontconfig>
```
`strace -f steam` :
```log
[pid 11930] access("/etc/fonts/local.conf", R_OK) = -1 ENOENT (No such file or directory)
```
fully strace has a so big size 686.0 MB, `grep font` upload here:

[grep.txt](https://github.com/NixOS/nixpkgs/files/15406194/grep.txt)

---

Why couldn't steam open the existing file `/etc/fonts/local.conf` ?
