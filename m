From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-manager: init at 1.5.2
Date: Sat, 18 Jan 2025 15:26:58 +0000
Message-ID: <372403.rc1921091822@nixpkgs.nixlore.dev>
In-Reply-To: <372403.patch.b712cb147338@nixpkgs.nixlore.dev>
References: <372403@nixpkgs.nixlore.dev> <372403.patch.b712cb147338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372403#discussion_r1921091822
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +    makeWrapper
> +    openssl
> +    wrapGAppsHook3
> +  ];
> +
> +  buildInputs = [
> +    ffmpeg
> +    openssl

```suggestion
    openssl
    libgbm
    nspr
    nss
```
These were previously taken out of the `nativeBuildInputs`. It is better to put them here. `nss`, `nspr` in particular can probably be removed from nativeBuildInputs too.

`libgbm` is preferred over `mesa` whenever possible, try replacing it elsewhere too.

```
error: auto-patchelf could not satisfy dependency libnss3.so wanted by /nix/store/g7jw74h8crzngch0mg6fkv1ngqw8z5ri-bs-manager-1.5.0-alpha.8/opt/BSManager/bs-manager
error: auto-patchelf could not satisfy dependency libnssutil3.so wanted by /nix/store/g7jw74h8crzngch0mg6fkv1ngqw8z5ri-bs-manager-1.5.0-alpha.8/opt/BSManager/bs-manager
error: auto-patchelf could not satisfy dependency libsmime3.so wanted by /nix/store/g7jw74h8crzngch0mg6fkv1ngqw8z5ri-bs-manager-1.5.0-alpha.8/opt/BSManager/bs-manager
error: auto-patchelf could not satisfy dependency libnspr4.so wanted by /nix/store/g7jw74h8crzngch0mg6fkv1ngqw8z5ri-bs-manager-1.5.0-alpha.8/opt/BSManager/bs-manager
error: auto-patchelf could not satisfy dependency libgbm.so.1 wanted by /nix/store/g7jw74h8crzngch0mg6fkv1ngqw8z5ri-bs-manager-1.5.0-alpha.8/opt/BSManager/bs-manager
```
