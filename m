From: "yeus" <yeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmodelica: v1.18.0 -> v1.22.3
Date: Thu, 30 Apr 2026 18:22:27 +0000
Message-ID: <303609.c4355113675@nixpkgs.nixlore.dev>
In-Reply-To: <303609@nixpkgs.nixlore.dev>
References: <303609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303609#issuecomment-4355113675
X-GitHub-Login: yeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also posting this here:

a nice workaround:


I found a nice workaround a while ago based on the open modelica images. Just add this here:

```
  home.shellAliases = {
    # Run OMEdit with neutral HOME and host home mounted at /home/host (read-only)
    docker-om = ''
      xhost +local:docker && \
      mkdir -p "$HOME/omc-home"
      docker run -it --rm \
        -e DISPLAY=$DISPLAY \
        -v /tmp/.X11-unix:/tmp/.X11-unix \
        -e HOME=/home/app \
        -v "$HOME/omc-home":/home/app:rw \
        -v "$HOME":/home/app/home:rw \
        --device /dev/dri \
        openmodelica/openmodelica:v1.25.1-gui \
        OMEdit
    '';
  };
```

I added this to my home manager for example. It downloads the openmodelica docker image and is fully functional with OMEdit as a desktop app on your system.
