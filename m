From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Tue, 23 Jul 2024 05:25:20 +0000
Message-ID: <326272.rc1687441508@nixpkgs.nixlore.dev>
In-Reply-To: <326272.rc1685732639@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.rc1685732639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1687441508
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +in stdenv.mkDerivation {
> +  pname = "libfprint-2-tod1-broadcom";
> +  inherit src version;
> +
> +  buildInputs       = [ libfprint-tod openssl wrapperLib ];
> +  nativeBuildInputs = [ autoPatchelfHook patchelfUnstable ];
> +
> +  installPhase = ''

@jtojnar: After having a closer look, I'm not sure how to

> […] rely on the default `installPhase`. […]

for the main derivation as you suggested. I first thought you meant to directly rely on the path to the dynamic library from the unpacked source, since the wrapper library has a runtime dependency on the unpacked source anyway, but that seems not very clean and the main derivation still needs to install the udev rules in  `$out/lib/udev/rules.d/` for `services.udev.packages` to work correctly, right?

I also checked the other libfprint-2-tod1-* packages (e.g., [libfprint-2-tod1-vfs0090](https://github.com/NixOS/nixpkgs/blob/681e984f8e3d66f4fd8a94ea28bb7a8b87b27216/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix#L24-L31), which use a similar overwrite of the `installPhase` as I do now (with the proper hooks).

So I currently would simply leave the overwritten `installPhase` as is (now with the proper hooks). But let me know if I'm overlooking something.
