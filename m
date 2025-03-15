From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Sat, 15 Mar 2025 13:42:53 +0000
Message-ID: <389363.rc1996865412@nixpkgs.nixlore.dev>
In-Reply-To: <389363.patch.b457b3934067@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev> <389363.patch.b457b3934067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#discussion_r1996865412
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
> @@ -0,0 +1,286 @@
> [...]
> +    substituteInPlace static/node_modules/@electron/packager/dist/packager.js \
> +      --replace-fail "await this.getElectronZipPath(downloadOpts)" "\"$(pwd)/electron.zip\""
> +
> +    cp -r static/node_modules resources/node_modules
> +  '';
> +
> +  yarnBuildScript = "release-electron";
> +

```suggestion

  desktopItem = makeDesktopItem {
    name = "com.logseq.Logseq";
    exec = "logseq %U";
    terminal = false;
    icon = "com.logseq.Logseq";
    type = "Application";
    comment = "A privacy-first, open-source platform for knowledge management and collaboration.";
    desktopName = "Logseq";
    startupWMClass = "Logseq";
    mimeTypes = "x-scheme-handler/logseq";
    categories = ["Utility"];
  };
```
