From: "cyrillzadra" <cyrillzadra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: improve runtime patching
Date: Thu, 09 May 2024 13:18:14 +0000
Message-ID: <310182.c2102645302@nixpkgs.nixlore.dev>
In-Reply-To: <310182@nixpkgs.nixlore.dev>
References: <310182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310182#issuecomment-2102645302
X-GitHub-Login: cyrillzadra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched my input to your podman fix branch

```
  inputs = {
    nixpkgs = {
#      url = "github:NixOS/nixpkgs/nixos-unstable";
      url = "github:WxNzEMof/nixpkgs/podman-5-fixes";
    };
  };
```

updated my system with

```
nix flake update 
nixos-rebuild switch --flake .#nixos
```

Now executing `curl --unix-socket /var/run/user/1000/podman/podman.sock http://localhost/info` returns a json instead of an 500 error. 👍
