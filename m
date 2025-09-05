From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdarr-server: init at 2.25.01
Date: Fri, 05 Sep 2025 07:57:53 +0000
Message-ID: <344525.c3257428635@nixpkgs.nixlore.dev>
In-Reply-To: <344525@nixpkgs.nixlore.dev>
References: <344525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344525#issuecomment-3257428635
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi together,

since the author is not responding at the last open [issue](https://github.com/HaveAGitGat/Tdarr/issues/1179), I will share my last state of work here. Maybe any other can find an error on the nix module or a workaround. Maybe even the bug itself and can assist.
Feel free to change it and post your version here (or link something here).
Thanks to @Alexnortung, this based on his work.

The status is that both (node and server) booting up and the log is clear of errors and warns (when you edit the configs).

Things to do:
1. Add the `node.nix` with this content:
    ```
    with import <nixpkgs> {}; # bring all of Nixpkgs into scope
    
    {
      stdenv,
      lib,
      makeWrapper,
      fetchzip,
      ffmpeg,
      mkvtoolnix-cli,
      handbrake,
      ccextractor,
    }:
    
    let
      binName = "Tdarr_Node";
      # Not used at the moment
      #trayBinName = "Tdarr_Node_Tray";
    in
    stdenv.mkDerivation rec {
      pname = "tdarr-node";
      version = "2.46.01";
      src = fetchzip {
        # Urls can be found here https://storage.tdarr.io/versions.json
        url = "https://storage.tdarr.io/versions/${version}/linux_x64/Tdarr_Node.zip";
        hash = "sha256-JSHEzp0NwB21tZkGe3PuKOsDfDkcNfA56BXbonGOAq8=";
        stripRoot = false;
      };
    
      nativeBuildInputs = [
        makeWrapper
      ];
    
      dontConfigure = true;
      dontBuild = true;
    
      patchPhase = ''
        # Remove bundled ffmpeg and ccextractor, since we are using the one from nixpkgs
        rm -rf ./assets/app/ffmpeg
        rm -rf ./assets/app/ccextractor
      '';
    
      installPhase = ''
        mkdir -p $out/bin
        mkdir -p $out/tdarr/assets/app
        cp -r ./ $out/tdarr
        makeWrapper $out/tdarr/${binName} $out/bin/${binName} \
          --set PATH ${lib.makeBinPath [
            ffmpeg
            handbrake
            mkvtoolnix-cli
            ccextractor
          ]}
      '';
    
      meta = with lib; {
        mainProgram = binName;
        description = "Distributed transcode automation";
        homepage = "https://tdarr.io";
        license = licenses.unfree;
        platforms = [ "x86_64-linux" ];
        maintainers = with maintainers; [ ];
      };
    }
    ```
2. Then create the `server.nix`with this content:
    ```
    with import <nixpkgs> {}; # bring all of Nixpkgs into scope
    
    {
      stdenv,
      lib,
      makeWrapper,
      fetchzip,
      ffmpeg,
      mkvtoolnix-cli,
      handbrake,
      ccextractor,
      apprise,
    }:
    
    let
      binName = "Tdarr_Server";
      # Not used at the moment
      #trayBinName = "Tdarr_Server_Tray";
    in
    stdenv.mkDerivation rec {
      pname = "tdarr-server";
      version = "2.46.01";
      src = fetchzip {
        # Urls can be found here https://storage.tdarr.io/versions.json
        url = "https://storage.tdarr.io/versions/${version}/linux_x64/Tdarr_Server.zip";
        hash = "sha256-X4DMG8FgSjBBCg48GvEJH65XZUHu3nvgrzWuX5ecWq0=";
        stripRoot = false;
      };
    
      nativeBuildInputs = [
        makeWrapper
      ];
    
      dontConfigure = true;
      dontBuild = true;
    
      patchPhase = ''
        # Remove bundled ffmpeg and ccextractor, since we are using the one from nixpkgs
        rm -rf ./assets/app/ffmpeg
        rm -rf ./assets/app/ccextractor
      '';
    
      installPhase = ''
        mkdir -p $out/bin
        cp -r ./ $out/tdarr
        makeWrapper $out/tdarr/${binName} $out/bin/${binName} \
        --set PATH ${lib.makeBinPath [
          ffmpeg
          handbrake
          mkvtoolnix-cli
          ccextractor
          apprise
        ]}
      '';
    
      meta = with lib; {
        mainProgram = binName;
        description = "Distributed transcode automation";
        homepage = "https://tdarr.io";
        license = licenses.unfree;
        platforms = [ "x86_64-linux" ];
        maintainers = with maintainers; [ ];
      };
    }
    ```
3. Add this services in you `configuration.nix`:
    ```
    let
      tdarr-server = pkgs.callPackage <PATHTOTHE>server.nix {};
      tdarr-node = pkgs.callPackage <PATHTOTHE>node.nix {};
    in {
    YOUR OTHER STUFF CAN BE HERE
    systemd.services = {
      tdarr_server = {
        enable = true;
        after = [ "network-online.target" ];
        requires = [ "network-online.target" ];
        wantedBy = [ "multi-user.target" ];
        description = "Tdarr Server";
        environment = { rootDataPath = "/opt/tdarr"; };
        serviceConfig = {
            Type = "simple";
            User = "root";
            ExecStart = "${tdarr-server}/bin/Tdarr_Server";
            RestartForceExitStatus = 100;
        };
      };
      tdarr_node = {
        enable = true;
        after = [ "tdarr_server.service" ];
        requires = [ "tdarr_server.service" ];
        wantedBy = [ "multi-user.target" ];
        description = "Tdarr Node";
        environment = { rootDataPath = "/opt/tdarr"; };
        serviceConfig = {
            Type = "simple";
            User = "root";
            ExecStartPre = "${pkgs.coreutils}/bin/sleep 3";
            ExecStart = "${tdarr-node}/bin/Tdarr_Node";
            RestartForceExitStatus = 100;
        };
      };
    };
    nixpkgs.config.allowUnfreePredicate = pkg:
      builtins.elem (lib.getName pkg) [
        "tdarr-server"
        "tdarr-node"
      ];
    };
    ```
    Feel fre to modify the `rootDataPath`as you desire. This is the path where Tdarr stores the configs, logs, etc.
4. Build your config, the services should start es well.
5. Navigate to your `rootDataPath` and add/overwrite these lines in the config for the node and server:
    ```
    "handbrakePath": "HandBrakeCLI",
    "ffmpegPath": "ffmpeg",
    "mkvpropeditPath": "mkvpropedit",
    "ffprobePath": "ffprobe",
    "ccextractorPath": "ccextractor",
    ```
6. Restart server and node. Thats it, you are good to go.
