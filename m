From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 19:24:16 +0000
Message-ID: <385636.c2692868647@nixpkgs.nixlore.dev>
In-Reply-To: <385636@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#issuecomment-2692868647
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, using clang is unnecessary: 
```
{
  lib,
  stdenv,
  cmake,
  fetchFromGitHub,
  pkg-config,
  versionCheckHook,
  boost,
  ffmpeg,
  glslang,
  llvmPackages,
  ncnn,
  spdlog,
  vulkan-headers,
  vulkan-loader,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "video2x";
  version = "6.4.0";

  src = fetchFromGitHub {
    owner = "k4yt3x";
    repo = "video2x";
    tag = finalAttrs.version;
    hash = "sha256-RdI+h9dFJOjr6mp71kYy6zxkN4wG8QWpWGnMsfQy85c=";
    fetchSubmodules = true;
  };

  postPatch = ''
    substituteInPlace src/fsutils.cpp \
      --replace-fail '/usr/share/video2x' '${placeholder "out"}/share/video2x'
  '';

  strictDeps = true;

  nativeBuildInputs = [
    cmake
    pkg-config
    glslang
  ];

  buildInputs =
    [
      ffmpeg
      ncnn
      spdlog
      vulkan-headers
      vulkan-loader
      boost
    ]
    ++ lib.optionals stdenv.cc.isClang [
      llvmPackages.openmp
    ];

  nativeInstallCheckInputs = [ versionCheckHook ];

  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

  meta = {
    description = "AI-powered video upscaling tool";
    changelog = "https://github.com/k4yt3x/video2x/releases/tag/${finalAttrs.version}/CHANGELOG.md";
    homepage = "https://github.com/k4yt3x/video2x";
    license = lib.licenses.agpl3Plus;
    platforms = lib.platforms.linux;
    mainProgram = "video2x";
    maintainers = [ lib.maintainers.matteopacini ];
  };
})
```
