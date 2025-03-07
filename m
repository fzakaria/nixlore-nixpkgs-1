From: "kagehisa" <kagehisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbip-ssh: init at 0-unstable-2024-10-09
Date: Fri, 07 Mar 2025 20:32:36 +0000
Message-ID: <374864.rc1985666587@nixpkgs.nixlore.dev>
In-Reply-To: <374864.rc1974427632@nixpkgs.nixlore.dev>
References: <374864@nixpkgs.nixlore.dev> <374864.rc1974427632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374864#discussion_r1985666587
X-GitHub-Login: kagehisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbip-ssh/package.nix b/pkgs/by-name/us/usbip-ssh/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "turistu";
> +    repo = "usbip-ssh";
> +    rev = "1b38f2d7854048bf6129ffe992f3c9caa630e377";
> +    hash = "sha256-3kGGMlIMTXnBVLgsZijc0yLbyaZZSDf7lr46mg0viWw=";
> +  };
> +

With my current attempt I tried to make sure usbip-ssh works as the author intended without the need to add additional dependencies on the remote-station or doing a major overhaul of the script.
On the build host that executes the script the path to the binaries (ssh, modprobe, perl) is added to the PATH of usbip-ssh via `wrapProgram` and `buildInputs`.
This way the remote-station does not need to be a nixos system or a linux host with nix installed and usbip-ssh uses the correct binaries from the store on the build host during execution.
Making sure the that perl, ssh and modprobe are available on the remote-station is imo. out of scope and is addressed by the error handling of usbip-ssh.
I tested this solution on nixos to nixos and nixos to non nixos linux systems. On nixos systems with `nix-shell --pure` and it worked perfectly.

@SuperSandro2000 : Would this be ok for you?
