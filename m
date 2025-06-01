From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Natron compilation error, breaks build.
Date: Sun, 01 Jun 2025 13:35:48 +0000
Message-ID: <355107.c2927242057@nixpkgs.nixlore.dev>
In-Reply-To: <355107@nixpkgs.nixlore.dev>
References: <355107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355107#issuecomment-2927242057
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any news? I also can't build natron with the latest unstable (~25.05):
```
ing with insufficient correlation.";
      |       ^~
/build/source/libs/libmv/libmv/tracking/track_region.cc: In function 'bool libmv::SamplePlanarPatch(const FloatImage&, const double*, const double*, int, int, FloatImage*, FloatImage*, double*, double*)':
/build/source/libs/libmv/./libmv/logging/logging.h:34:27: error: 'LogMessageVoidify' is not a member of 'google'; did you mean 'LogMessageInfo'?
   34 | true ? (void) 0 : google::LogMessageVoidify() & LOG(severity)
      |                           ^~~~~~~~~~~~~~~~~
/build/source/libs/libmv/./libmv/logging/logging.h:37:12: note: in expansion of macro 'LIBMV_LOG'
   37 | #define LG LIBMV_LOG(INFO)
      |            ^~~~~~~~~
/build/source/libs/libmv/libmv/tracking/track_region.cc:1563:5: note: in expansion of macro 'LG'
 1563 |     LG << "Can't sample patch: out of bounds.";
      |     ^~
/build/source/libs/OpenFX/HostSupport/src/ofxhParam.cpp:1014:2: warning: #warning "TODO: StrChoiceInstance" [-Wcpp]
 1014 | #warning "TODO: StrChoiceInstance"
      |  ^~~~~~~
[ 18%] Building CXX object libs/openMVG/CMakeFiles/openMVG.dir/openMVG/multiview/solver_essential_kernel.cpp.o
[ 18%] Building C object libs/qhttpserver/CMakeFiles/qhttpserver.dir/http-parser/http_parser.c.o
[ 18%] Building CXX object HostSupport/CMakeFiles/HostSupport.dir/__/libs/OpenFX/HostSupport/src/ofxhPluginCache.cpp.o
[ 18%] Building CXX object libs/openMVG/CMakeFiles/openMVG.dir/openMVG/multiview/solver_fundamental_kernel.cpp.o
make[2]: *** [libs/libmv/CMakeFiles/mv.dir/build.make:113: libs/libmv/CMakeFiles/mv.dir/libmv/autotrack/predict_tracks.cc.o] Error 1
[ 19%] Building CXX object libs/openMVG/CMakeFiles/openMVG.dir/openMVG/multiview/solver_homography_kernel.cpp.o
[ 19%] Building CXX object libs/openMVG/CMakeFiles/openMVG.dir/openMVG/multiview/solver_resection_kernel.cpp.o
[ 19%] Building CXX object libs/openMVG/CMakeFiles/openMVG.dir/openMVG/multiview/translation_averaging_solver_l2_chordal.cpp.o
[ 19%] Building CXX object HostSupport/CMakeFiles/HostSupport.dir/__/libs/OpenFX/HostSupport/src/ofxhPropertySuite.cpp.o
[ 19%] Building CXX object libs/openMVG/CMakeFiles/openMVG.dir/openMVG/multiview/translation_averaging_solver_softl1.cpp.o
[ 20%] Building CXX object libs/openMVG/CMakeFiles/openMVG.dir/openMVG/multiview/triangulation_nview.cpp.o
[ 20%] Building CXX object HostSupport/CMakeFiles/HostSupport.dir/__/libs/OpenFX/HostSupport/src/ofxhUtilities.cpp.o
[ 20%] Building CXX object libs/openMVG/CMakeFiles/openMVG.dir/openMVG/multiview/triangulation.cpp.o
[ 20%] Linking CXX static library libqhttpserver.a
[ 20%] Built target qhttpserver
[ 21%] Building CXX object HostSupport/CMakeFiles/HostSupport.dir/__/libs/OpenFX_extensions/ofxhParametricParam.cpp.o
[ 21%] Building CXX object libs/openMVG/CMakeFiles/openMVG.dir/openMVG/numeric/numeric.cpp.o
[ 21%] Building CXX object libs/openMVG/CMakeFiles/openMVG.dir/openMVG/system/timer.cpp.o
[ 21%] Linking CXX static library libHostSupport.a
[ 21%] Built target HostSupport
make[2]: *** [libs/libmv/CMakeFiles/mv.dir/build.make:183: libs/libmv/CMakeFiles/mv.dir/libmv/multiview/homography.cc.o] Error 1
make[2]: *** [libs/libmv/CMakeFiles/mv.dir/build.make:225: libs/libmv/CMakeFiles/mv.dir/libmv/tracking/track_region.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:597: libs/libmv/CMakeFiles/mv.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 21%] Linking CXX static library libopenMVG.a
[ 21%] Built target openMVG
make: *** [Makefile:146: all] Error 2
```
@puffnfresh
