From: "11raob" <11raob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rstudio / rstudioWrapper
Date: Sun, 09 Feb 2025 14:05:11 +0000
Message-ID: <380639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380639
X-GitHub-Login: 11raob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Using flakes and rstudioWrapper to install a set of R packages for RStudio to use from within `configuration.nix` file.

The errors I receive are given in appropriate block below.

The pertinent code in `configuration.nix` is:
```
  environment.systemPackages = with pkgs; 
  let 
    RStudio-with-selected-packages = rstudioWrapper.override{
      packages = with rPackages; [
        ascii  # added 20240403; suggested for knitr / asciidoc processing
        babynames
        BiocManager
        # codetools  # dependency of a parent package
        # curl  # dependency of a parent package
        DataExplorer
        datasauRus
        devtools
        dlookr
        # dplyr  # dependency of a parent package
        duckdb
        dygraphs  # added 20241116
        explore
        # extrafont  # dependency of a parent package
        flextable
        # forecast  # added 20240302; dependency of tidyquant
        gapminder
        gganimate
        # ggrepel  # dependency of a parent package
        ggridges
        ggstatsplot
        ggthemes
        # gifski  # problematic---SHA256 sum does not match; installation / build fails
        # gt  # dependency of a parent package
        gtExtras  # removed 20241013; fails to build
        gtsummary # removed 20241013; fails to build
        # here  # dependency of a parent package
        # ISLR  # dependency of a parent package
        # janitor  # dependency of a parent package
        GWalkR  # added 20240814
        jpeg
        # knitr  # dependency of a parent package
        Lahman
        # markdown  # dependency of a parent package
        # magick  # dependency of a parent package
        nycflights13
        openxlsx2
        # palmerpenguins  # dependency of a parent package
        plotly
        # png  # dependency of a parent package
        # purrr  # dependency of a parent package
        quarto
        rasciidoc  # added 20240403; is a wrapper to knitr and asciidoc; uses a system installation of asciidoc if installed else downloads sources
        # reshape2  # dependency of a parent package
        # RcppArmadillo  # added 20240302; dependency of tidyquant
        remotes  # added 20240403; helpful to install a package from GitLab
        report
        reticulate
        # rlang  # dependency of a parent package
        # rmarkdown  # dependency of a parent package
        # rstudioapi  # dependency of a parent package
        # sass  # dependency of a parent package
        # scales  # dependency of a parent package
        # shiny  # dependency of a parent package
        # showtext  # dependency of a parent package
        SimDesign
        sjPlot
        skimr
        SmartEDA
        spotifyr
        summarytools
        swirl
        targets
        tidymodels
        # tidyselect  # dependency of a parent package
        tidyquant  # added 20240302
        tidyverse
        # tinytex  # dependency of a parent package
        Tmisc
        tvthemes
        # webshot  # dependency of a parent package
        writexl
        # xml2  # dependency of a parent package
      ];
    };

  in

  [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    RStudio-with-selected-packages  # trying again after updating nix-channel nixos on 20241116
  . . . 
  ];


```
### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Here:


RStudio> make[1]: *** [CMakeFiles/Makefile2:641: src/cpp/core/CMakeFiles/rstudio-core.dir/all] Error 2
RStudio> make: *** [Makefile:156: all] Error 2
error: builder for '/nix/store/ds3ca9ljlpdkyq86mabiz4y7xzzdg9i4-RStudio-2024.04.2+764.drv' failed with exit code 2;
       last 25 log lines:
       >       |                      ~                       ^
       >       |                                              )
       > /build/source/src/cpp/core/include/core/ExponentialBackoff.hpp:40:46: error: expected ')' before '&' token
       >    40 |    ExponentialBackoff(boost::asio::io_service& ioService,
       >       |                      ~                       ^
       >       |                                              )
       > /build/source/src/cpp/core/include/core/ExponentialBackoff.hpp:58:17: error: 'io_service' in namespace 'boost::asio' does not name a type; did you mean 'use_service'?
       >    58 |    boost::asio::io_service& ioService_;
       >       |                 ^~~~~~~~~~
       >       |                 use_service
       > /build/source/src/cpp/core/ExponentialBackoff.cpp:23:39: error: expected constructor, destructor, or type conversion before '(' token
       >    23 | ExponentialBackoff::ExponentialBackoff(boost::asio::io_service& ioService,
       >       |                                       ^
       > /build/source/src/cpp/core/ExponentialBackoff.cpp:37:39: error: expected constructor, destructor, or type conversion before '(' token
       >    37 | ExponentialBackoff::ExponentialBackoff(boost::asio::io_service& ioService,
       > /build/source/src/cpp/core/ExponentialBackoff.cpp: In member function 'bool rstudio::core::ExponentialBackoff::next()':
       > /build/source/src/cpp/core/ExponentialBackoff.cpp:105:61: error: 'ioService_' was not declared in this scope
       >   105 |             boost::make_shared<boost::asio::deadline_timer>(ioService_, timeout);
       >       |                                                             ^~~~~~~~~~
       > [  8%] Building CXX object src/cpp/core/CMakeFiles/rstudio-core.dir/HtmlUtils.cpp.o
       > make[2]: *** [src/cpp/core/CMakeFiles/rstudio-core.dir/build.make:205: src/cpp/core/CMakeFiles/rstudio-core.dir/ExponentialBackoff.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:641: src/cpp/core/CMakeFiles/rstudio-core.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
```
### Additional context

_No response_

### System metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
these 5 paths will be fetched (0.46 MiB download, 8.71 MiB unpacked):
  /nix/store/83jpg0nha0gp1pggdvsk7zh6wn5lgm00-file-5.45
  /nix/store/hi0n0389lgyjp7v95q7wmxrf3db448xp-gnu-config-2024-01-01
  /nix/store/xjlvb8x7z3f5rxxswa3c6ghay74a58jm-patchelf-0.15.0
  /nix/store/gw0swsnbfk9l8d1il70psm8b3r5m33jv-stdenv-linux
  /nix/store/sjdccq7ywcpfjnmisl0ah60b7rg1cjpf-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/hi0n0389lgyjp7v95q7wmxrf3db448xp-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/83jpg0nha0gp1pggdvsk7zh6wn5lgm00-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/xjlvb8x7z3f5rxxswa3c6ghay74a58jm-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sjdccq7ywcpfjnmisl0ah60b7rg1cjpf-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/gw0swsnbfk9l8d1il70psm8b3r5m33jv-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.61, NixOS, 25.05 (Warbler), 25.05.20241115.5e4fbfb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380639
