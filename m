From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.8.1
Date: Sat, 23 Nov 2024 18:59:08 +0000
Message-ID: <358215.c2495621846@nixpkgs.nixlore.dev>
In-Reply-To: <358215@nixpkgs.nixlore.dev>
References: <358215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358215#issuecomment-2495621846
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I made a [PR upstream](https://github.com/prusa3d/PrusaSlicer/pull/13609) to fix all these build issues. I expect it to be merged with the next alpha of 2.9.0, but it might be the case that it's backported to 2.8.*. Note that it replaces the patches used in the current derivation for 2.8.0, and sidesteps some of the more hacky solutions used elsewhere. See the [issue](https://github.com/prusa3d/PrusaSlicer/issues/13608) for extensive discussions on what the problems were and why this is the right approach.

In any case, here is my overlay that incorporates all the fixes.

```nix
final: prev:
(prev.prusa-slicer.override {
    opencascade-occt_7_6 = prev.opencascade-occt_7_6.overrideAttrs {
      version = "7.6.1";
      src = prev.fetchurl {
        name = "occt-V7_6_1.tar.gz";
        url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=V7_6_1;sf=tgz";
        hash = "sha256-PZVrLSbR7nWsArIeg47YtHMdnpFAHK5K80VbVrAA9W0=";
      };
    };
}).overrideAttrs (final: old: rec {
  version = "2.8.1";
  src = prev.fetchFromGitHub {
    owner = "prusa3d";
    repo = "PrusaSlicer";
    hash = "sha256-nMLZvvZLIOChCLn8A9sOph1lqWsHb00eTG8z98/l0C8=";
    rev = "version_${version}";
  };

  buildInputs = old.buildInputs ++ [ prev.webkitgtk_4_0 ];

  prePatch = old.prePatch + ''
    rm cmake/modules/FindEigen3.cmake
    rm cmake/modules/FindDBus.cmake
  '';
  
  patches = [
    (prev.writeText "linker-fixes.patch" ''
       --- a/src/libslic3r/CMakeLists.txt
       +++ b/src/libslic3r/CMakeLists.txt
       @@ -596,6 +596,7 @@ target_link_libraries(libslic3r PUBLIC
            libigl
            agg
            ankerl
       +    boost_headeronly
        )
        
        if (APPLE)
       --- a/CMakeLists.txt
       +++ b/CMakeLists.txt
       @@ -246,7 +246,7 @@ if (CMAKE_SYSTEM_NAME STREQUAL "Linux")
            set(THREADS_PREFER_PTHREAD_FLAG ON)
            find_package(Threads REQUIRED)
       
       -    find_package(DBus REQUIRED)
       +    find_package(DBus1 REQUIRED)
        endif()
         
        if (CMAKE_COMPILER_IS_GNUCC OR CMAKE_COMPILER_IS_GNUXX)
       --- a/src/slic3r/CMakeLists.txt
       +++ b/src/slic3r/CMakeLists.txt
       @@ -383,6 +383,7 @@ set(SLIC3R_GUI_SOURCES
        )
            
        find_package(NanoSVG REQUIRED)
       +find_package(OpenSSL REQUIRED)
            
        if (APPLE)
            list(APPEND SLIC3R_GUI_SOURCES
       @@ -438,6 +439,9 @@ target_link_libraries(
            NanoSVG::nanosvgrast
            stb_dxt
            fastfloat
       +    OpenSSL::SSL
       +    OpenSSL::Crypto
       +    boost_headeronly
        )
              
        if (MSVC))
       @@ -443,7 +443,7 @@ target_link_libraries(
        if (MSVC)
            target_link_libraries(libslic3r_gui PUBLIC Setupapi.lib)
        elseif (CMAKE_SYSTEM_NAME STREQUAL "Linux")
       -    target_link_libraries(libslic3r_gui PUBLIC ''${DBUS_LIBRARIES})
       +    target_link_libraries(libslic3r_gui PUBLIC ''${DBus1_LIBRARIES})
        elseif (APPLE)
            target_link_libraries(libslic3r_gui PUBLIC ''${DISKARBITRATION_LIBRARY} ''${COREWLAN_LIBRARY})
        endif()
       '')
  ];
})
```

(For reference, the only additional patch needed for 2.9.0-alpha1 is this
```nix
(prev.writeText "boost-filesystem.patch" ''
       --- a/src/slic3r/GUI/BackgroundSlicingProcess.cpp
       +++ b/src/slic3r/GUI/BackgroundSlicingProcess.cpp
       @@ -120,7 +120,7 @@ BackgroundSlicingProcess::~BackgroundSlicingProcess()
               std::string prefix = boost::filesystem::path(m_temp_output_path).filename().string();
               prefix = prefix.substr(0, prefix.find('_'));
            for (const auto& entry : boost::filesystem::directory_iterator(temp_dir)) {
       -        if (entry.is_regular_file()) {
       +        if (boost::filesystem::is_regular_file(entry.path())) {
                    const std::string filename = entry.path().filename().string();
                    if (boost::starts_with(filename, prefix) && boost::ends_with(filename, ".gcode"))
                        boost::filesystem::remove(entry);
    '')
```
)

One nitpick for discussion, should a derivation for `opencascade-occt-7_6_1` be created in `nixpkgs` rather than overriding it inline here? I think it makes sense, since there is precedent for pinned versions already (i.e. `opencascade-occt_7_6` which is currently `7.6.2` vs `opencascade-occt` which is currently `7.8.1`).
