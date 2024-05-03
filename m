From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rstudio does not find fonts
Date: Fri, 03 May 2024 04:38:20 +0000
Message-ID: <308710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308710
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using rstudio in a development flake, and passing some fonts via buildInputs:

```
      {
        devShells.default = pkgs.mkShell {
          packages = [ pkgs.bashInteractive ];
          buildInputs = with pkgs; [
            R rPackages.pagedown chromium pandoc RStudio-with-my-packages
            google-fonts font-awesome
          ];
          shellHook = "rstudio .";
        };
      });
```
But in R Studio `extrafont::fonts()` returns `NULL`. Am I doing something wrong?

Thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308710
