From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: coerce flake option to string
Date: Fri, 19 Apr 2024 06:38:59 +0000
Message-ID: <305004.c2065858768@nixpkgs.nixlore.dev>
In-Reply-To: <305004@nixpkgs.nixlore.dev>
References: <305004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305004#issuecomment-2065858768
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat configuration.nix
{
  config,
  ...
}:
{
  boot.isContainer = true;

  programs.nh = {
    enable = true;
    flake = /etc/nixos;
  };
}

$ nix build -I nixos-config=configuration.nix -I nixpkgs=. -f ./nixos config.system.build.toplevel

$ grep FLAKE result/etc/set-environment
export FLAKE="/etc/nixos"
```

If anything, you can't access /etc/nixos with flake's evaluation sandbox, in which case you can use a string type, not a path type (`"/etc/nixos"`)
