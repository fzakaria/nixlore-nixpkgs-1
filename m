From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Thu, 10 Apr 2025 10:16:12 +0000
Message-ID: <345652.c2792260168@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#issuecomment-2792260168
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xabufr Yes, I was working on that now. Similarily as you suggested it can be overriden like this now:

```
services.omada.package = pkgs.omada-software-controller.override {
  mongodb = mongodb-ce.overrideAttrs (oldAttrs: {
    version = "7.0.16";
    src = fetchurl {
      url = "https://fastdl.mongodb.org/linux/mongodb-linux-x86_64-ubuntu2204-7.0.16.tgz";
      hash = "sha256-N2wliumxBLiIFCFLwyFKLg0TANgZLSTYxGJZ82SGZCI=";
    };
  });
};
```

As soon as it's officially supported, the MongoDB stuff should be removed from the package anyway.

And the upgrade also succeeded on my machine.
