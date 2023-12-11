From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: ollama and ollama-webui as NixOS modules
Date: Mon, 11 Dec 2023 14:38:38 +0000
Message-ID: <273556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273556
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

To make open-source large langue models (LLM) accessible there are projects like [Ollama](ollama.ai) that make it almost trivial to download and run them locally on a consumer computer.
We already have [Ollama in Nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/misc/ollama/default.nix), but that can only be run conveniently in a terminal (and doesn't store previous chats). What's missing is a web UI, e.g. [Ollama-WebUI](https://github.com/ollama-webui/ollama-webui) that mimics ChatGPT's frontend and integrates nicely with Ollama.

My request is to add Ollama-WebUI (the only satisfactory web UI i could find) to Nixpkgs, and then to create NixOS modules to have them both as convenient services to deploy.
I've managed to piece together some working config with some rough edges to start with:

```
# Download LLMs per api
# curl http://localhost:11434/api/pull -d '{ "name": "llama2" }'
{ self, pkgs, config, lib, ... }:

with lib;

let
  cfg = config.services.ollama;

  ollama-webui-static = pkgs.buildNpmPackage rec {
    pname = "ollama-webui";
    version = "0.0.1";

    src = pkgs.fetchFromGitHub {
      owner = "ollama-webui";
      repo = "ollama-webui";
      rev = "970a71354b5dabc48862731dae2a0bfef733bfa9";
      sha256 = "5cHxHh2rHk/WGw8XyroKqCBG1Do+GnTvkgnX711bPEQ=";
      # hash = "sha256-noidea2er";
    };
    npmDepsHash = "sha256-N+wyvyKqsDfUqv3TQbxjuf8DF0uEJ7OBrwdCnX+IMZ4=";

    PUBLIC_API_BASE_URL = "http://localhost:11434/api";

    # Ollama URL for the backend to connect
    # The path '/ollama/api' will be redirected to the specified backend URL
    OLLAMA_API_BASE_URL = "http://localhost:11434/api";
    # npm run build creates a static "build" folder.
    installPhase = ''
      cp -R ./build $out
    '';
    # meta = with pkgs.stdenv.lib; {
    #   homepage = "https://github.com/my-username/my-repo";
    #   description = "ChatGPT-Style Web Interface for Ollama";
    #   license = licenses.mit;
    #   # maintainers = [ maintainers.john ];
    # };
  };
  ollama-webui = pkgs.writeShellScriptBin "ollama-webui" ''
    # cors: allow broswer to make requests to ollama on different port than website
    ${pkgs.nodePackages.http-server}/bin/http-server ${ollama-webui-static} --cors='*' --port 8080
  '';
in {

  options = {
    services.ollama = {
      enable = mkOption {
        type = types.bool;
        description = "Enable Ollama service.";
        default = true;
      };

      host = mkOption rec {
        type = types.str;
        default = "127.0.0.1";
        example = default;
        description = "The host/domain name";
      };

      port = mkOption {
        type = types.port;
        default = 11434;
        description = ''
          The port to serve ollama over.
        '';
      };

    };
  };

  config = mkIf cfg.enable {

    # create a Linux user that will run ollama
    # and has access rights to store LLM files.
    users.users.ollama = {
      name = "ollama";
      group = "ollama";
      description = "Ollama user";
      isSystemUser = true;
    };
    # suggested by Nix build, no idea why
    users.groups.ollama = { };

    systemd.services.ollama = {
      description = "Ollama Service";
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];

      environment = {
        # make ollama accesible to outside of localhost
        OLLAMA_HOST = "0.0.0.0:${toString cfg.port}";
        # allow acces from web-uis under some url, otherwise ollama returns 403 forbidden due to CORS.
        OLLAMA_ORIGINS = "http://localhost:8080,http://10.0.0.10:*";
        # need to create this folder manually for user ollama for now.
        HOME = "/var/lib/ollama";
      };

      serviceConfig = {
        ExecStart = "${pkgs.unstable.ollama}/bin/ollama serve";
        # DynamicUser = "true";
        User = "ollama";
        Type = "simple";
        Restart = "always";
        # RestartSec = 3;
        KillMode = "process";
      };
    };
    systemd.services.ollama-webui = {
      description = "Ollama WebUI Service";
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];

      serviceConfig = {
        ExecStart = "${ollama-webui}/bin/ollama-webui";
        # DynamicUser = "true";
        User = "ollama";
        Type = "simple";
        Restart = "always";
        # RestartSec = 3;
        # KillMode = "process";
      };
    };
  };
}

```

@elohmeier  @dit7ya Would that be a good idea, since you were involved in adding Ollama to nixpkgs? (thanks a lot btw)

**Metadata**

* homepage URL:  None yet
* source URL: https://github.com/ollama-webui/ollama-webui
* license: mit
* platforms: unix, linux, darwin

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273556
