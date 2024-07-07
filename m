From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numad: 0.5 -> 0.5-unstable-2023-09-06
Date: Sun, 07 Jul 2024 13:59:20 +0000
Message-ID: <315168.rc1667700532@nixpkgs.nixlore.dev>
In-Reply-To: <315168.patch.24fbb752bfdf@nixpkgs.nixlore.dev>
References: <315168@nixpkgs.nixlore.dev> <315168.patch.24fbb752bfdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315168#discussion_r1667700532
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/numad/default.nix b/pkgs/os-specific/linux/numad/default.nix
> @@ -1,26 +1,23 @@
> [...]
> -  ];
>    postPatch = ''
>      substituteInPlace Makefile --replace "install -m" "install -Dm"
>    '';
>  
>    makeFlags = [ "prefix=$(out)" ];
>  
> +  passthru.updateScript = unstableGitUpdater { };

The version `0` will not match the [other distros](https://repology.org/project/numad/versions), what about

```suggestion
  passthru.updateScript = unstableGitUpdater {
    tagConverter = ''( read tag; test "$tag" = "0" && tag=0.5; echo "$tag" )'';
  };
```
