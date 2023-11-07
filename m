From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itk: unvendor some of the dependencies
Date: Tue, 07 Nov 2023 20:00:29 +0000
Message-ID: <265927.rc1385485078@nixpkgs.nixlore.dev>
In-Reply-To: <265927.rc1384412700@nixpkgs.nixlore.dev>
References: <265927@nixpkgs.nixlore.dev> <265927.rc1384412700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265927#discussion_r1385485078
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
> @@ -63,20 +71,31 @@ stdenv.mkDerivation {
> [...]
>    # This admittedly is a hack and seems like an issue with VTK 9's CMake configuration.
> -  propagatedBuildInputs = vtk.propagatedBuildInputs;
> -
> -  postInstall = ''
> -    wrapProgram "$out/bin/h5c++" --prefix PATH ":" "${pkg-config}/bin"
> -  '';
> +  propagatedBuildInputs = [
> +    # Unvendored dependencies such as GDCM must be propagated:

If not, libraries build against ITK fail at configure time (unless all these ITK deps are added as buildInputs, which is anti-modular) since ITK still expects to be able to find the relevant headers (and presumably the same issue would come up at build/link time as well).
