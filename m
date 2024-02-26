From: "mevatron" <mevatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ollama: 0.1.24 -> 0.1.26
Date: Mon, 26 Feb 2024 19:58:50 +0000
Message-ID: <290363.c1965147193@nixpkgs.nixlore.dev>
In-Reply-To: <290363@nixpkgs.nixlore.dev>
References: <290363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290363#issuecomment-1965147193
X-GitHub-Login: mevatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abysssol Thanks for the tip there, and thanks again for keeping ollama up to date! I was able to confirm CUDA is working with the following:

```
services.ollama = {
        enable = true;
        package = (pkgs-unstable.ollama.override  {
            enableCuda = true;
            linuxPackages.nvidia_x11 = config.hardware.nvidia.package;
        });
    };
 ```
