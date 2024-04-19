From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: coerce flake option to string
Date: Fri, 19 Apr 2024 06:46:41 +0000
Message-ID: <305004.c2065867456@nixpkgs.nixlore.dev>
In-Reply-To: <305004@nixpkgs.nixlore.dev>
References: <305004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305004#issuecomment-2065867456
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that toString has a different implementation that string interpolation:

```
$ cat flake.nix
{
  outputs = _: {
    a = builtins.toString /etc/nixos;
    b = "${/etc/nixos}";
  };
}

$ nix eval .#a
"/etc/nixos"

$ nix eval .#b
"/nix/store/92iarj2qa7kfalx247sqa333i995zycr-nixos"
```

https://github.com/NixOS/nix/issues/7327
