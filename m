From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Sun, 29 Sep 2024 04:46:31 +0000
Message-ID: <344225.rc1779906820@nixpkgs.nixlore.dev>
In-Reply-To: <344225.patch.2bd8a88ea5b7@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.patch.2bd8a88ea5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1779906820
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    keywords = [
> +      "Database"
> +      "SQL"
> +    ];
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;

```suggestion
stdenv.mkDerivation (finalAttrs:{
  pname = "dbvisualizer";
  version = "24.2.2";
  
  underscoreVersion = lib.concatStringsSep "_" (lib.splitString "." finalAttrs.version);

  desktopEntry = makeDesktopItem {
    name = "dbvisualizer";
    desktopName = "DB Visualizer";
    tryExec = "dbvis";
    exec = "dbvis";
    icon = "dbvisualizer";
    categories = [ "Development" ];
    terminal = false;
    keywords = [
      "Database"
      "SQL"
    ];
  };
```
