From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {llvm,triton-llvm}: fix nondeterministic hang
Date: Tue, 25 Mar 2025 03:00:55 +0000
Message-ID: <392651.rc2011212706@nixpkgs.nixlore.dev>
In-Reply-To: <392651.r2712178619@nixpkgs.nixlore.dev>
References: <392651@nixpkgs.nixlore.dev> <392651.r2712178619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392651#discussion_r2011212706
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/llvm-exegesis-timeout.patch b/pkgs/development/compilers/llvm/common/llvm/llvm-exegesis-timeout.patch
> @@ -0,0 +1,27 @@
> [...]
> ++            timeout=1,
> +         )
> +         return return_code == 0
> +-    except OSError:
> ++    except (OSError, subprocess.TimeoutExpired):
> +         print("could not exec llvm-exegesis")
> +         return False
> +

This probably should be `pkgs/development/compilers/llvm/17/llvm/llvm-exegesis-timeout.patch`
