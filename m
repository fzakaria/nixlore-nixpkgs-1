From: "xabufr" <xabufr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Thu, 10 Apr 2025 09:13:52 +0000
Message-ID: <345652.c2792094438@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#issuecomment-2792094438
X-GitHub-Login: xabufr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch for AVX :+1: 

Maybe we can let `mongodb-7_0` as a default, and let users decide to override it if they want/can run it into more powerful CPU?
Something like:

```
services.omada.package = pkgs.omada-software-controller.override {
  mongodb-7_0 = mongodb-ce.overrideAttrs (oldAttrs: {
    version = "7.0.16";
    src = fetchurl {
      url = "https://fastdl.mongodb.org/linux/mongodb-linux-x86_64-ubuntu2204-7.0.16.tgz";
      hash = "sha256-N2wliumxBLiIFCFLwyFKLg0TANgZLSTYxGJZ82SGZCI=";
    };
  });
};
```
?
