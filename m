From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: fix build for unstable branch
Date: Tue, 18 Feb 2025 23:07:06 +0000
Message-ID: <383071.c2667125382@nixpkgs.nixlore.dev>
In-Reply-To: <383071@nixpkgs.nixlore.dev>
References: <383071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383071#issuecomment-2667125382
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on `darwin` with:
```
[ 90%] ./bin/otbQgisDescriptor OpticalCalibration lib/otb/applications ./share/otb/description/
[ 90%] ./bin/otbQgisDescriptor ExtractROI lib/otb/applications ./share/otb/description/
[ 90%] ./bin/otbQgisDescriptor ReadImageInfo lib/otb/applications ./share/otb/description/
make[2]: *** [Modules/Core/Wrappers/QGIS/src/CMakeFiles/generate_descriptors.dir/build.make:197: share/otb/description/BundleToPerfectSensor.txt] Segmentation fault: 11
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [Modules/Core/Wrappers/QGIS/src/CMakeFiles/generate_descriptors.dir/build.make:453: share/otb/description/ReadImageInfo.txt] Segmentation fault: 11
make[2]: *** [Modules/Core/Wrappers/QGIS/src/CMakeFiles/generate_descriptors.dir/build.make:281: share/otb/description/ExtractROI.txt] Segmentation fault: 11
make[2]: *** [Modules/Core/Wrappers/QGIS/src/CMakeFiles/generate_descriptors.dir/build.make:417: share/otb/description/OpticalCalibration.txt] Segmentation fault: 11
make[2]: *** [Modules/Core/Wrappers/QGIS/src/CMakeFiles/generate_descriptors.dir/build.make:425: share/otb/description/Pansharpening.txt] Segmentation fault: 11
make[1]: *** [CMakeFiles/Makefile2:13991: Modules/Core/Wrappers/QGIS/src/CMakeFiles/generate_descriptors.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
