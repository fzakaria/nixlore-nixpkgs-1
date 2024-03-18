From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Mon, 18 Mar 2024 15:18:33 +0000
Message-ID: <293058.rc1528763723@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1527563030@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1527563030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1528763723
X-GitHub-Login: ckiee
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

Have you tried xrgears? The path here should definitely be made absolute since it's set in both ~/.config and /etc/xdg and those are different depths. [My personal branch](https://github.com/ckiee/nixpkgs/tree/c21c0114f7dec00d414b2f6d47839660b786c96d/pkgs/by-name/wi/wivrn/package.nix) has `--replace "../../../" "../../../../../.."` and that makes it work for `~/.config`, so this fails:

```
[nix-shell:~]$ rm ~/.config/openxr/1/active_runtime.json
 
[nix-shell:~]$ xrgears
Error [GENERAL |  | OpenXR-Loader] : /etc/xdg/openxr/1/active_runtime.json library /nix/store/g4mhqnn6ky2s4hncf8v7z13k53kficjn-wivrn-0.11/share/openxr/1/../../../../../nix/store/g4mhqnn6ky2s4hncf8v7z13k53kficjn-wivrn-0.11/lib/libopenxr_wivrn.so does not appear to exist
Error [GENERAL | xrEnumerateInstanceExtensionProperties | OpenXR-Loader] : RuntimeInterface::LoadRuntimes - failed to load a runtime
Error [GENERAL | xrEnumerateInstanceExtensionProperties | OpenXR-Loader] : Failed to find default runtime with RuntimeInterface::LoadRuntime()
Error [GENERAL | xrEnumerateInstanceExtensionProperties | OpenXR-Loader] : Failed querying extension properties
[e] xr.c:55 | Failed to enumerate instance extensions. [XR_ERROR_RUNTIME_UNAVAILABLE]
 
[e] main.cpp:395 | OpenXR graphics initialization failed.
 
```
But it would work otherwise. I'll test with the absolute paths eventually.
