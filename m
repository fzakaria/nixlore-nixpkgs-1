From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I cannot run auth.appimage in NixOS. error while loading shared libraries: libepoxy.so.0
Date: Thu, 24 Oct 2024 16:21:36 +0000
Message-ID: <350383.c2435727492@nixpkgs.nixlore.dev>
In-Reply-To: <350383@nixpkgs.nixlore.dev>
References: <350383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350383#issuecomment-2435727492
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please refrain from personal attacks towards each other. A NixOS user may or may not be familiarised with nix language and programming in general, but that should not stop them from asking questions. 

I do acknowledge that our documentations are not the best in the world but they help, once you begin to learn the ropes of the Nix language.

@zi3m5f please do not close issues unless we are confirmed that the issue is resolved. And do be more gentle with new users, please keep in mind that they might not have the knowledge and experience as you.

@universish I understand the pain of not understanding how these things work, the distro NixOS, is heavily dependent on the Nix package manager, and in turn the Nix language.

To customise the distro and its features, knowing a bit of the Nix language here and there, is essential. It may be tempting to ask ChatGPT or other tools of the sort for help here and there, but ChatGPT really hallucinates when asked about the Nix language, providing incorrect answers.  Searching for answers and asking in our [NixOS discourse](https://discourse.nixos.org/), or browsing [through the Wiki](https://nixos.org/manual/nixpkgs/stable/#chap-overrides) might get you somewhere.

There's also another guide I personally use, it's very good in my opinion for beginners. https://nixos-and-flakes.thiscute.world/nixpkgs/overriding

The particular problem here is that, `appimage-run` does not have the libraries it needs, and since each package in Nix package manager is isolated from each other, you can't just install the libraries seperately without overriding the package (knowledge of nix is needed in this case). You need to override certain features of the concerned package to make it work. The package will then be rebuilt during a system upgrade which will fix the issues (hopefully if we did it correctly).

We only add essential libraries by default to `appimage-run` as we don't want to clutter our users' system by providing too much. As not every appimage packaged have these requirements of additional libraries in the system.

The solution provided by @zi3m5f is correct and works for me. And should be for you as well, unless we are missing something.

```
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      # Extra libraries and packages for Appimage run
      extraPkgs = pkgs:
        with pkgs; [
          libepoxy
          brotli
          xdg-user-dirs
        ];
    };
  };
```
Additionally I needed to `chmod +x /path/to/file.appimage` and run `export GDK_BACKEND=x11` is the terminal and then running the appimage from the terminal was successful. You may need to uninstall the affected packages that were installed during testing using `nix-env`. It is always recommended to opt for adding packages to `environment.systemPackages` in your configuration and then rebuilding instead of manually installing by `nix-env` or `nix env`.
To get a package temporarily in your current shell (like when you want to test something), you can use `nix-shell -p packageName` instead. It doesn't clutter user environment.


If the above steps do not work, please do provide the logs related to crash/breakage so we can figure this out.

On another note, if a package is available in our repos, you can just use the package by adding it to `environment.systemPackages`, it reduces the overhead of non native implementations like Appimage/Flatpaks. To quickly find which packages and options we have available NixOS you can use search.nixos.org. https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=ente-auth
