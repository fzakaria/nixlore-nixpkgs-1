From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: when starting minecraft through prismlauncher screen flickers after loading screen
Date: Wed, 17 Jan 2024 00:33:09 +0000
Message-ID: <269017.c1894738813@nixpkgs.nixlore.dev>
In-Reply-To: <269017@nixpkgs.nixlore.dev>
References: <269017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269017#issuecomment-1894738813
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheBunnyMan123

I had glibc issues too that was caused by java being set to a nix store path, for example `/nix/store/q6g0d4ay38ydn99z2n5249fma8267ym3-openjdk-19.0.2+7/lib/openjdk/bin/java` which I assume causes issues after a system update.
To fix this, make sure your java (Prism Launcher -> Settings -> Java -> java path OR instance -> Edit -> Settings -> Java installation) is set to `java`  and you have the correct version of java installed.
For running old and new minecraft versions, I make symlinks to java 8 and 21 using Nix, and just put `java-8` or `java-21` to the java field for each instance:
```nix
environment.sessionVariables.PATH = [
  "$HOME/.local/bin"
];

home-manager.users.<user> = {
  home.file = with lib; with pkgs; {
    ".local/bin/java-8".source = getExe' jdk8 "java";
    ".local/bin/java-21".source = getExe' jdk21 "java";
  };
}
```
The flickering black screen is most likely a graphics driver issue, have you installed them correctly? [Nvidia](https://nixos.wiki/wiki/Nvidia) needs some extra tweeking.
