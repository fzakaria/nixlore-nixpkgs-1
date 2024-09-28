From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 20:29:15 +0000
Message-ID: <345171.rc1779750627@nixpkgs.nixlore.dev>
In-Reply-To: <345171.patch.26fb54e2e536@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev> <345171.patch.26fb54e2e536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#discussion_r1779750627
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/packages.nix b/pkgs/applications/virtualization/xen/packages.nix
> @@ -24,10 +24,15 @@ let
>        '';
>      };
>    };
> +  # Broken with python 3.12+ when using internal QEMU due to https://github.com/NixOS/nixpkgs/issues/253751
> +  python3 = python311;

```suggestion
  standard = {
    ...
    python3 = python311;
  };
  slim = {
    ...
    python3 = python;
  };
```
...
```nix
inherit (standard) meta python3;
...
inherit (slim) meta python3;
```
If we can build `xen-slim` with an unpinned python, we definitely should.
