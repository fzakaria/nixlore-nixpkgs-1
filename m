From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openusd: fix build
Date: Sat, 08 Feb 2025 08:18:48 +0000
Message-ID: <380003.c2644718012@nixpkgs.nixlore.dev>
In-Reply-To: <380003@nixpkgs.nixlore.dev>
References: <380003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380003#issuecomment-2644718012
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also this fails to build with the following error on `x86_64-linux`:
```
openusd-x86_64-linux> FAILED: pxr/imaging/hdSt/CMakeFiles/hdSt.dir/materialXFilter.cpp.o
openusd-x86_64-linux> /nix/store/4ijy8jbsiqmj37avrk83gn2m903486mr-gcc-wrapper-14-20241116/bin/g++ -DARCH_EXPORTS=1 -DAR_EXPORTS=1 -DBOOST_EXPORTS=1 -DBOOST_NO_CXX98_FUNCTION_BASE -DCAMERAUTIL_EXPORTS=1 -DGARCH_EXPORTS=1 -DGEOMUTIL_EXPORTS=1 -DGF_EXPORTS=1 -DGLF_EXPORTS=1 -DGLX_GLXEXT_PROTOTYPES -DGL_GLEXT_PROTOTYPES -DHDAR_EXPORTS=1 -DHDEMBREE_EXPORTS=1 -DHDGP_EXPORTS=1 -DHDMTLX_EXPORTS=1 -DHDSI_EXPORTS=1 -DHDSTORM_EXPORTS=1 -DHDST_EXPORTS=1 -DHDX_EXPORTS=1 -DHD_EXPORTS=1 -DHF_EXPORTS=1 -DHGIGL_EXPORTS=1 -DHGIINTEROP_EXPORTS=1 -DHGI_EXPORTS=1 -DHIOAVIF_EXPORTS=1 -DHIOOIIO_EXPORTS=1 -DHIO_EXPORTS=1 -DJS_EXPORTS=1 -DKIND_EXPORTS=1 -DMFB_ALT_PACKAGE_NAME=hdSt -DMFB_PACKAGE_MODULE=HdSt -DMFB_PACKAGE_NAME=hdSt -DNDR_EXPORTS=1 -DPCP_EXPORTS=1 -DPEGTL_EXPORTS=1 -DPLUG_EXPORTS=1 -DPXOSD_EXPORTS=1 -DPXR_BOOST_PYTHON_NO_PY_SIGNATURES -DPXR_BUILD_LOCATION=usd -DPXR_GL_SUPPORT_ENABLED -DPXR_MATERIALX_SUPPORT_ENABLED -DPXR_OIIO_PLUGIN_ENABLED -DPXR_OSL_SUPPORT_ENABLED -DPXR_PLUGIN_BUILD_LOCATION=../plugin/usd -DPYTHON_EXPORTS=1 -DSDF_EXPORTS=1 -DSDRGLSLFX_EXPORTS=1 -DSDROSL_EXPORTS=1 -DSDR_EXPORTS=1 -DTF_EXPORTS=1 -DTRACE_EXPORTS=1 -DTS_EXPORTS=1 -DUSDABC_EXPORTS=1 -DUSDAPPUTILS_EXPORTS=1 -DUSDBAKEMTLX_EXPORTS=1 -DUSDDRACO_EXPORTS=1 -DUSDGEOM_EXPORTS=1 -DUSDHYDRA_EXPORTS=1 -DUSDIMAGINGGL_EXPORTS=1 -DUSDIMAGING_EXPORTS=1 -DUSDLUX_EXPORTS=1 -DUSDMEDIA_EXPORTS=1 -DUSDMTLX_EXPORTS=1 -DUSDPHYSICS_EXPORTS=1 -DUSDPROCIMAGING_EXPORTS=1 -DUSDPROC_EXPORTS=1 -DUSDRENDER_EXPORTS=1 -DUSDRIPXRIMAGING_EXPORTS=1 -DUSDRI_EXPORTS=1 -DUSDSEMANTICS_EXPORTS=1 -DUSDSHADERS_EXPORTS=1 -DUSDSHADE_EXPORTS=1 -DUSDSKELIMAGING_EXPORTS=1 -DUSDSKEL_EXPORTS=1 -DUSDUI_EXPORTS=1 -DUSDUTILS_EXPORTS=1 -DUSDVOLIMAGING_EXPORTS=1 -DUSDVOL_EXPORTS=1 -DUSD_EXPORTS=1 -DVT_EXPORTS=1 -DWORK_EXPORTS=1 -I/build/source/build/pxr/imaging/hdSt -I/build/source/pxr/imaging/hdSt -I/build/source/build/include -isystem /nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/include/python3.12 -Wall -Wformat-security -pthread -Wno-deprecated -Wno-deprecated-declarations -Wno-unused-local-typedefs -Wno-maybe-uninitialized  -O3 -DNDEBUG -std=c++17 -fPIC -MD -MT pxr/imaging/hdSt/CMakeFiles/hdSt.dir/materialXFilter.cpp.o -MF pxr/imaging/hdSt/CMakeFiles/hdSt.dir/materialXFilter.cpp.o.d -o pxr/imaging/hdSt/CMakeFiles/hdSt.dir/materialXFilter.cpp.o -c /build/source/pxr/imaging/hdSt/materialXFilter.cpp
openusd-x86_64-linux> /build/source/pxr/imaging/hdSt/materialXFilter.cpp: In function ‘void pxrInternal_v0_24_11__pxrReserved__::_UpdatePrimvarNodes(const MaterialX_v1_39_1::DocumentPtr&, const HdMaterialNetwork2&, const std::set<SdfPath>&, MaterialX_v1_39_1::StringMap*, MaterialX_v1_39_1::StringMap*)’:
openusd-x86_64-linux> /build/source/pxr/imaging/hdSt/materialXFilter.cpp:513:64: error: base operand of ‘->’ has non-pointer type ‘const MaterialX_v1_39_1::TypeDesc’
openusd-x86_64-linux>   513 |             (*mxHdPrimvarMap)[texCoordName] = mx::Type::VECTOR2->getName();
openusd-x86_64-linux>       |                                                                ^~
openusd-x86_64-linux> /build/source/pxr/imaging/hdSt/materialXFilter.cpp: In function ‘const MaterialX_v1_39_1::TypeDesc* pxrInternal_v0_24_11__pxrReserved__::_GetMxTypeDescription(const std::string&)’:
openusd-x86_64-linux> /build/source/pxr/imaging/hdSt/materialXFilter.cpp:644:9: error: no matching function for call to ‘std::map<std::__cxx11::basic_string<char>, const MaterialX_v1_39_1::TypeDesc*>::map(<brace-enclosed initializer list>)’
openusd-x86_64-linux>   644 |         };
openusd-x86_64-linux>       |         ^
openusd-x86_64-linux> In file included from /nix/store/zs2gq6fkglrd28g1nxlb8waqq37cdc2z-gcc-14-20241116/include/c++/14-20241116/map:63,
openusd-x86_64-linux>                  from /build/source/pxr/base/tf/hash.h:19,
openusd-x86_64-linux>                  from /build/source/pxr/base/tf/enum.h:16,
openusd-x86_64-linux>                  from /build/source/pxr/base/tf/stringUtils.h:20,
openusd-x86_64-linux>                  from /build/source/pxr/base/vt/value.h:26,
openusd-x86_64-linux>                  from /build/source/pxr/imaging/hd/types.h:14,
openusd-x86_64-linux>                  from /build/source/pxr/imaging/hdSt/materialParam.h:13,
openusd-x86_64-linux>                  from /build/source/pxr/imaging/hdSt/materialXFilter.cpp:7:
o
```
