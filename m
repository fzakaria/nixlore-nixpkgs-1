From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: anythingllm
Date: Fri, 05 Jun 2026 09:07:11 +0000
Message-ID: <383725.c4629891311@nixpkgs.nixlore.dev>
In-Reply-To: <383725@nixpkgs.nixlore.dev>
References: <383725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383725#issuecomment-4629891311
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just vibe-coded this, the apps can open but not yet tested. Human improvements are very welcome
```
{ lib, appimageTools, fetchurl }:

let
  pname = "anythingllm-desktop";
  version = "1.13.0";

  src = fetchurl {
    url = "https://cdn.anythingllm.com/latest/AnythingLLMDesktop.AppImage";
    hash = "sha256-1qxj31ATm3fEwMHyH5CyOZMiHvCkBmX5vA7V9e7SRzU=";
  };

  appimageContents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  runScript = ''
    sh -c '
    rm -f /etc/os-release
    cat > /etc/os-release << EOS
    NAME="Ubuntu"
    ID=ubuntu
    ID_LIKE=debian
    VERSION_ID="24.04"
    VERSION_CODENAME=noble
    PRETTY_NAME="Ubuntu 24.04 LTS"
    EOS
    case "''${XDG_SESSION_TYPE:-}" in
      wayland)
        exec appimage-exec.sh -w ${appimageContents} -- \
          --no-sandbox --enable-features=UseOzonePlatform \
          --ozone-platform=wayland --enable-wayland-ime "$@"
        ;;
      *)
        exec appimage-exec.sh -w ${appimageContents} -- \
          --no-sandbox "$@"
        ;;
    esac
    ' sh "$@"
  '';

  extraInstallCommands = ''
    install -Dm644 ${appimageContents}/anythingllm-desktop.desktop $out/share/applications/anythingllm-desktop.desktop
    substituteInPlace $out/share/applications/anythingllm-desktop.desktop \
      --replace-fail 'Exec=AppRun --no-sandbox %U' \
        'Exec=${pname} --no-sandbox %U'

    install -Dm644 ${appimageContents}/usr/share/icons/hicolor/0x0/apps/anythingllm-desktop.png \
      $out/share/icons/hicolor/256x256/apps/anythingllm-desktop.png
  '';

  meta = {
    description = "Desktop chat interface for AnythingLLM running locally";
    longDescription = ''
      AnythingLLM is a local AI chat interface that can run LLMs, RAG pipelines,
      and multi-agent workflows entirely on your own hardware. AnythingLLM Desktop
      bundles the AnythingLLM server, frontend, and a Chromium-based webview into a
      single desktop application.
    '';
    homepage = "https://anythingllm.com";
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    mainProgram = "anythingllm-desktop";
    maintainers = [ ];
  };
}

```
