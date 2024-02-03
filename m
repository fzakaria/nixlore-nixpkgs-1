From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Medical 3D Slicer
Date: Sat, 03 Feb 2024 20:12:39 +0000
Message-ID: <284537.c1925444723@nixpkgs.nixlore.dev>
In-Reply-To: <284537@nixpkgs.nixlore.dev>
References: <284537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284537#issuecomment-1925444723
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried... Seems a lot of work... The problem is at buildPhase, when it does not find an dependency it's trying to download it. 
```
[  3%] Performing download step (git clone) for 'SurfaceToolbox'
[  3%] Performing download step (git clone) for 'MultiVolumeExplorer'
[  4%] Performing download step (git clone) for 'BRAINSTools'
[  4%] Performing download step (git clone) for 'vtkAddon'
[  5%] Performing download step (download, verify and extract) for 'CTKAPPLAUNCHER'
[  5%] Performing download step (git clone) for 'CompareVolumes'
[  5%] Performing download step (git clone) for 'LandmarkRegistration'
[  5%] Performing download step (git clone) for 'SimpleFilters'
[  5%] Performing download step (git clone) for 'MultiVolumeImporter'
[  5%] Performing download step (download, verify and extract) for 'python-source'
[  6%] Performing download step (git clone) for 'CTKAppLauncherLib'
```

I'm not sure it will require additional work to force it to use system python.

Requires at least:
- [ ] https://github.com/Slicer/SlicerSurfaceToolbox
- [ ] https://github.com/Slicer/vtkAddon
- [ ] https://github.com/Slicer/LandmarkRegistration
- [ ] https://teem.sourceforge.net/index.html
- [ ] https://github.com/commontk/AppLauncher
- [ ] https://github.com/fedorov/MultiVolumeExplorer
- [ ] https://github.com/pieper/CompareVolumes
- [ ] https://github.com/BRAINSia/BRAINSTools
- [ ] https://github.com/SimpleITK/SlicerSimpleFilters ? we have `simpleitk` but a module?

BUT when trying to enable system `vtk` i've got 
```
-- SuperBuild -         CTKAPPLAUNCHER[OK] (SYSTEM)
CMake Error at SuperBuild/External_CTKAPPLAUNCHER.cmake:21 (message):
  Enabling Slicer_USE_SYSTEM_CTKAPPLAUNCHER is not supported !
Call Stack (most recent call first):
  CMake/ExternalProjectDependency.cmake:890 (include)
  SuperBuild/External_python.cmake:35 (ExternalProject_Include_Dependencies)
  CMake/ExternalProjectDependency.cmake:890 (include)
  SuperBuild/External_VTK.cmake:14 (ExternalProject_Include_Dependencies)
  CMake/ExternalProjectDependency.cmake:890 (include)
  SuperBuild/External_teem.cmake:11 (ExternalProject_Include_Dependencies)
  CMake/ExternalProjectDependency.cmake:890 (include)
  CMake/ExternalProjectDependency.cmake:964 (ExternalProject_Include_Dependencies)
  SuperBuild.cmake:473 (ExternalProject_Include_Dependencies)
  CMakeLists.txt:773 (include)
  ```

---

If someone want's to work on this, my work: [gist](https://gist.github.com/raspher/9bf953bdc4c85271048999cd9bcadfca) I don't have idea how to package it (i'm novice here 🥲 )
