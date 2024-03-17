From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sun, 17 Mar 2024 18:17:04 +0000
Message-ID: <293058.rc1527578281@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1527563030@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1527563030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1527578281
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  # The CMakeList has relative directory paths that cause malformation of the path. https://github.com/Meumeu/WiVRn/issues/47
> +  # What it is: ../../..//nix/store/...
> +  # What it should be: ../../../../nix/store/...
> +  # Details about the required path here (Section 3): https://monado.freedesktop.org/valve-index-setup.html
> +  patchPhase = ''
> +    substituteInPlace ./server/CMakeLists.txt \
> +      --replace "../../../" "../../../.."
> +  '';

> > `# What it is: ../../..//nix/store/...`
> > `# What it should be: ../../../../nix/store/...`
> 
> This can be summarised as abusing `${prefix}/CMAKE_INSTALL_${COMPONENT}DIR` instead of `${CMAKE_INSTALL_FULL_${COMPONENT}DIR`

I changed that comment, look at the updated one

> That's not really in the scope of this package. What do you mean _by steam_? It's the OXR loader's job?

More so just figuring out where to place it so that it gets found in a system-wide path. It should be found in `/etc/xdg/openxr/1/active_runtime.json` as described in [here](https://github.com/KhronosGroup/OpenXR-SDK-Source/blob/main/specification/loader/runtime.adoc) but I am unsuccessful in that regard.
