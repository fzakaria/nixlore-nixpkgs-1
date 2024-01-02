From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Image repart improvements
Date: Tue, 02 Jan 2024 19:09:05 +0000
Message-ID: <277633.rc1439736447@nixpkgs.nixlore.dev>
In-Reply-To: <277633.patch.a34af9a9556e@nixpkgs.nixlore.dev>
References: <277633@nixpkgs.nixlore.dev> <277633.patch.a34af9a9556e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277633#discussion_r1439736447
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -75,6 +95,17 @@ runCommand name
> [...]
> -    image.raw \
> +    ${imageFile} \
>      | tee repart-output.json
> +
> +  # Compression is implemented in the same derivation as opposed to in a
> +  # separate derivation to allow users to save disk space. Disk images are
> +  # already very space intensive so we want to allow users to mitigate this.
> +  if [[ ${toString compression.enable} ]]; then

To fix the error:
```suggestion
  if ${lib.boolToString compression.enable}; then
```
