From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: f3d unstabe broken
Date: Fri, 20 Oct 2023 22:25:19 +0000
Message-ID: <262328.c1773466480@nixpkgs.nixlore.dev>
In-Reply-To: <262328@nixpkgs.nixlore.dev>
References: <262328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262328#issuecomment-1773466480
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcdarwin [seems knowledgable](https://github.com/NixOS/nixpkgs/blame/7c9cc5a6e5d38010801741ac830a3f8fd667a7a0/pkgs/applications/graphics/f3d/default.nix#L18)

```
$ nix shell github:nixos/nixpkg/5e4c2ada4fcd54b99d56d7bd62f384511a7e2593#f3d -c ldd /nix/store/4i8yradpa76d1cggh3nlp66ncmx467x3-f3d-2.2.1/bin/f3d
	linux-vdso.so.1 (0x00007ffe7ddbd000)
	libf3d.so.2 => /nix/store/4i8yradpa76d1cggh3nlp66ncmx467x3-f3d-2.2.1/bin/../lib/libf3d.so.2 (0x00007fd2034d5000)
	libstdc++.so.6 => /nix/store/xq05361kqwzcdamcsxr4gzg8ksxrb8sg-gcc-12.3.0-lib/lib/libstdc++.so.6 (0x00007fd203200000)
	libm.so.6 => /nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libm.so.6 (0x00007fd203120000)
	libgcc_s.so.1 => /nix/store/xq05361kqwzcdamcsxr4gzg8ksxrb8sg-gcc-12.3.0-lib/lib/libgcc_s.so.1 (0x00007fd2034b4000)
	libc.so.6 => /nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libc.so.6 (0x00007fd202f3a000)
	libvtkInteractionWidgets.so.1 => not found
	libvtkRenderingContext2D.so.1 => not found
	libvtkImagingHybrid.so.1 => not found
	libvtkRenderingVolumeOpenGL2.so.1 => not found
	libvtkImagingMath.so.1 => not found
	libvtkRenderingVolume.so.1 => not found
	libvtkInteractionStyle.so.1 => not found
	libvtkRenderingAnnotation.so.1 => not found
	libvtkRenderingOpenGL2.so.1 => not found
	libvtkRenderingHyperTreeGrid.so.1 => not found
	libvtkRenderingUI.so.1 => not found
	libvtkglew.so.1 => not found
	libGLX.so.0 => /nix/store/5zd85k2fa0j29xh8s5nk4j3ps1kywb0b-libGL-1.6.0/lib/libGLX.so.0 (0x00007fd20347a000)
	libOpenGL.so.0 => /nix/store/5zd85k2fa0j29xh8s5nk4j3ps1kywb0b-libGL-1.6.0/lib/libOpenGL.so.0 (0x00007fd20344d000)
	libX11.so.6 => /nix/store/mmbrp9hidybljp7nkhr14hl41n0d6vhy-libX11-1.8.6/lib/libX11.so.6 (0x00007fd202df5000)
	libvtkIOParallel.so.1 => not found
	libvtkjsoncpp.so.1 => not found
	libvtkIOXML.so.1 => not found
	libvtkIOCityGML.so.1 => not found
	libvtkIOPLY.so.1 => not found
	libvtkIOImport.so.1 => not found
	libvtkIOGeometry.so.1 => not found
	libvtkIOImage.so.1 => not found
	libvtkIOLegacy.so.1 => not found
	libvtkRenderingCore.so.1 => not found
	libvtkFiltersSources.so.1 => not found
	libvtkFiltersGeneral.so.1 => not found
	libvtkFiltersGeometry.so.1 => not found
	libvtkImagingCore.so.1 => not found
	libvtkIOExodus.so.1 => not found
	libvtkFiltersCore.so.1 => not found
	libvtkIOXMLParser.so.1 => not found
	libvtkIOCore.so.1 => not found
	libvtkCommonExecutionModel.so.1 => not found
	libvtkCommonDataModel.so.1 => not found
	libvtkCommonSystem.so.1 => not found
	libvtkCommonTransforms.so.1 => not found
	libvtkCommonMisc.so.1 => not found
	libvtkCommonMath.so.1 => not found
	libvtkCommonCore.so.1 => not found
	libvtksys.so.1 => not found
	libdl.so.2 => /nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libdl.so.2 (0x00007fd20343c000)
	/nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/ld-linux-x86-64.so.2 => /nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib64/ld-linux-x86-64.so.2 (0x00007fd2035fa000)
	libvtkkissfft.so.1 => not found
	libvtkexodusII.so.1 => not found
	libvtknetcdf.so.1 => not found
	libvtkhdf5_hl.so.1 => not found
	libvtkhdf5.so.1 => not found
	libXext.so.6 => /nix/store/y58nyfyirliridd8bggiapcjnslgf023-libXext-1.3.5/lib/libXext.so.6 (0x00007fd202de0000)
	libGLdispatch.so.0 => /nix/store/v8dsxqva19dfz8p92spjplb3j5j2b1zy-libglvnd-1.6.0/lib/libGLdispatch.so.0 (0x00007fd202d27000)
	libpthread.so.0 => /nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libpthread.so.0 (0x00007fd203433000)
	libxcb.so.1 => /nix/store/s75c944lmz04d2bmisbwvkkp92f5k1hm-libxcb-1.15/lib/libxcb.so.1 (0x00007fd202cfc000)
	libXau.so.6 => /nix/store/39dvsflhp75v6m4pnwwl7vhb5g57npi0-libXau-1.0.11/lib/libXau.so.6 (0x00007fd20342e000)
	libXdmcp.so.6 => /nix/store/n7rw45lry3cmrpvk4y2qvbzk9dxn0vl1-libXdmcp-1.1.4/lib/libXdmcp.so.6 (0x00007fd202cf4000)
```
