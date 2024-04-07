From: "dchambers" <dchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: Add needed rocm libraries to rocmPath
Date: Sun, 07 Apr 2024 18:12:25 +0000
Message-ID: <297447.c2041549524@nixpkgs.nixlore.dev>
In-Reply-To: <297447@nixpkgs.nixlore.dev>
References: <297447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297447#issuecomment-2041549524
X-GitHub-Login: dchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much @abysssol, that did it! :tada:

In case any other NixOS noobs come this way in the future, here's the config I added to my `configuration.nix` to make this work:

```nix
  nixpkgs.overlays = [
    (final: prev: {
      ollama = prev.ollama.override { acceleration = "rocm"; };
    })
  ];

```
