From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: move to package by name
Date: Sat, 17 Aug 2024 00:16:22 +0000
Message-ID: <334396.rc1720485252@nixpkgs.nixlore.dev>
In-Reply-To: <334396.rc1715414168@nixpkgs.nixlore.dev>
References: <334396@nixpkgs.nixlore.dev> <334396.rc1715414168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334396#discussion_r1720485252
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26878,8 +26878,7 @@ with pkgs;
>  
>    ocf-resource-agents = callPackage ../os-specific/linux/ocf-resource-agents { };
>  
> -  open-vm-tools = callPackage ../applications/virtualization/open-vm-tools { };
> -  open-vm-tools-headless = open-vm-tools.override { withX = false; };

The case pointed out in the documentation is for a different situation:

```nix
package = callPackage path/to/package/default.nix { ffmpeg = ffmpeg_5; };
```

Usually an expression like that happens because the upstream developers of `package` did not update their code to work with the most recent `ffmpeg`.

In this case, the only method to migrate to by name is by keeping a call to `callPackage`.

```nix
package = callPackage ../by-name/pa/package/package.nix { ffmpeg = ffmpeg_5; };
```

because, obviously,

```nix
package = package.override { ffmpeg = ffmpeg_5; };
```

would cause a recursive loop.
