From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ghidra: init
Date: Wed, 22 Jan 2025 16:46:24 +0000
Message-ID: <375831.rc1925647370@nixpkgs.nixlore.dev>
In-Reply-To: <375831.rc1925632250@nixpkgs.nixlore.dev>
References: <375831@nixpkgs.nixlore.dev> <375831.rc1925632250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375831#discussion_r1925647370
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ghidra.nix b/nixos/modules/programs/ghidra.nix
> @@ -0,0 +1,45 @@
> [...]
> +          [sys.path.append(p) for p in "${
> +            (makePythonPath [
> +              psutil
> +              protobuf
> +            ])
> +          }".split(":")]
> +          end
> +        '';

Probably useless, ghidra only loads https://pypi.org/project/ghidragdb/ , so you only really need its dependencies to be available. 
We might want to add this as a general option to gdb though, but that's outside of the scope of this PR IMHO
