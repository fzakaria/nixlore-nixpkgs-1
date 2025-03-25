From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: fix dynamically linked error in copilot-language-server derivation
Date: Tue, 25 Mar 2025 10:27:45 +0000
Message-ID: <391748.c2750793903@nixpkgs.nixlore.dev>
In-Reply-To: <391748@nixpkgs.nixlore.dev>
References: <391748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391748#issuecomment-2750793903
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like using an FHS solves the issue (the issue author tested it himself). I can either create a PR myself or my config can be implemented here, I am fine with both approaches.

I am not sure on how to treat the problem.. either have one package which is build using fhs or have two packages, one without and one with fhs. I implemented the solution using a flag, but it can be split into two files if needed:
```nix
{
  lib,
  stdenv,
  buildFHSEnv,
  fetchzip,
  nix-update-script,
  withFHS ? true,
}:

let
  arch =
    {
      aarch64-darwin = "arm64";
      aarch64-linux = "arm64";
      x86_64-darwin = "x64";
      x86_64-linux = "x64";
    }
    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
  os =
    {
      aarch64-darwin = "darwin";
      aarch64-linux = "linux";
      x86_64-darwin = "darwin";
      x86_64-linux = "linux";
    }
    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
  copilot-language-server = stdenv.mkDerivation (finalAttrs: {
    pname = "copilot-language-server";
    version = "1.280.0";
    # version = "1.286.0";
    # version = "1.290.0";

    src = fetchzip {
      url = "https://github.com/github/copilot-language-server-release/releases/download/${finalAttrs.version}/copilot-language-server-native-${finalAttrs.version}.zip";
      hash = "sha256-s47WaWH0ov/UazQCOFBUAO6ZYgCmCpQ1o79KjAVJFh4=";
      # hash = "sha256-yYsfp3Hdph8zOTkycjjV8nnWe0bT1QYgVSzSHVJ6HzM=";
      # hash = "sha256-ELOSeb3Z7AI8pjDhtUIRoaf+4UXjXKEu/OJ2CLQno6A=";
      stripRoot = false;
    };

    installPhase = ''
      runHook preInstall

      install -Dt "$out"/bin "${os}-${arch}"/copilot-language-server

      runHook postInstall
    '';

    dontStrip = true;

    passthru.updateScript = nix-update-script { };

    meta = {
      description = "Use GitHub Copilot with any editor or IDE via the Language Server Protocol";
      homepage = "https://github.com/features/copilot";
      # license = {
      #   deprecated = false;
      #   free = false;
      #   fullName = "GitHub Copilot Product Specific Terms";
      #   redistributable = false;
      #   shortName = "GitHub Copilot License";
      #   url = "https://github.com/customer-terms/github-copilot-product-specific-terms";
      # };
      mainProgram = "copilot-language-server";
      platforms = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      maintainers = with lib.maintainers; [
        arunoruto
        wattmto
      ];
    };
  });

  copilot-language-server-fhs = buildFHSEnv {
    name = "copilot-language-server";
    targetPkgs = pkgs: [
      pkgs.stdenv.cc.cc.lib # libstdc++.so.6
      # pkgs.zlib # libz.so.1
      # pkgs.openssl # libssl.so.3/libcrypto.so.3
    ];
    runScript = "${copilot-language-server}/bin/copilot-language-server";

    meta = copilot-language-server.meta // {
      description = copilot-language-server.meta.description + " (FHS-wrapped)";
    };
  };
in
if withFHS then copilot-language-server-fhs else copilot-language-server
```

(The licence was commented out, since it complained that it was unfree during local building)
