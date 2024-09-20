From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: illixr
Date: Fri, 20 Sep 2024 04:52:44 +0000
Message-ID: <292661.c2362819149@nixpkgs.nixlore.dev>
In-Reply-To: <292661@nixpkgs.nixlore.dev>
References: <292661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292661#issuecomment-2362819149
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very confused as to what's going on here. Here's a derivation that builds in case anyone wants to take this up:
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  autoPatchelfHook,
  boost,
  cmake,
  eigen,
  git,
  glew,
  libGLU,
  opencv,
  pkg-config,
  spdlog,
  sqlite,
  xorg,
  yaml-cpp,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "illixr";
  version = "3.2.0";

  src = fetchFromGitHub {
    owner = "ILLIXR";
    repo = "ILLIXR";
    rev = "refs/tags/v${finalAttrs.version}";
    hash = "sha256-litzexltWXxZOsTJN8RNNdO0OTSNDyUnxqMNnGaxQPI=";
  };

  postPatch = ''
    # For some reason cmake <-> pkg-config is not working. Manually tell cmake where to find OpenGL, GLU, and yaml-cpp
    substituteInPlace CMakeLists.txt \
      --replace-fail "pkg_check_modules(gl REQUIRED gl)" "find_package(OpenGL REQUIRED)" \
      --replace-fail "pkg_check_modules(glu REQUIRED glu)" "# GLU already covered by OpenGL"
    echo "set(Yamlcpp_EXTERNAL Yes)" > cmake/GetYamlcpp.cmake
    echo "set(yaml-cpp_INCLUDE_DIRS ${yaml-cpp}/include)" >> cmake/GetYamlcpp.cmake
    echo "set(yaml-cpp_LIBDIR ${yaml-cpp}/lib)" >> cmake/GetYamlcpp.cmake
    echo "set(yaml-cpp_LIBRARIES yaml-cpp)" >> cmake/GetYamlcpp.cmake

    # Cherry on top: remove the installation to $HOME/.illixr/profiles
    substituteInPlace CMakeLists.txt \
      --replace-fail 'DESTINATION $ENV{HOME}/.illixr/profiles' "DESTINATION /tmp/.illixr/profiles"
  ''; 

  /* Not all plugins are enabled. The following build plugins are disabled:
--   audio_pipeline                    : Disabled
--   debugview                         : Disabled
--   depthai                           : Disabled
--   gldemo                            : Disabled
--   ground_truth_slam                 : Disabled
--   gtsam_integrator                  : Disabled
--   offline_cam                       : Disabled
--   offline_imu                       : Disabled
--   offload_data                      : Disabled
--   offload_vio.device_rx             : Disabled
--   offload_vio.device_tx             : Disabled
--   offload_vio.server_rx             : Disabled
--   offload_vio.server_tx             : Disabled
--   passthrough_integrator            : Disabled
--   pose_lookup                       : Disabled
--   pose_prediction                   : Disabled
--   realsense                         : Disabled
--   record_imu_cam                    : Disabled
--   rk4_integrator                    : Disabled
--   timewarp_gl                       : Disabled
--   zed                               : Disabled
--   fauxpose                          : Disabled
--   display_vk                        : Disabled
--   native_renderer                   : Disabled
--   timewarp_vk                       : Disabled
--   vkdemo                            : Disabled
--   openni                            : Disabled
--   record_rgb_depth                  : Disabled
--   openvins                          : Disabled
  */
  nativeBuildInputs = [
    autoPatchelfHook # The build is so scuffed autoPatchelfHook is needed to find its own shared library
    cmake
    pkg-config
  ];
  buildInputs = [
    boost
    eigen
    git
    glew
    libGLU
    opencv
    spdlog
    sqlite
    xorg.libX11
    yaml-cpp
  ];
})
```
