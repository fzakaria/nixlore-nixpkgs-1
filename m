From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: 0.4.18 -> 0.5.3
Date: Wed, 06 Dec 2023 09:06:42 +0000
Message-ID: <272353.rc1416958237@nixpkgs.nixlore.dev>
In-Reply-To: <272353.patch.3e6ae42d56b6@nixpkgs.nixlore.dev>
References: <272353@nixpkgs.nixlore.dev> <272353.patch.3e6ae42d56b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272353#discussion_r1416958237
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -1,82 +1,77 @@
> [...]
> +    # prevent meson from installing git hooks...
> +    # https://github.com/libproxy/libproxy/issues/262
> +    echo -e "#!${lib.getExe bash}\nexit 0" > data/install-git-hook.sh
> +    chmod +x data/install-git-hook.sh
> +  '';
>  
>    nativeBuildInputs = [
> +    gi-docgen

Use `devdoc` output? And move the docs there manually until https://github.com/NixOS/nixpkgs/pull/187042 is merged?
