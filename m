From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: wuimg
Date: Mon, 12 May 2025 01:40:41 +0000
Message-ID: <405934.c2870478922@nixpkgs.nixlore.dev>
In-Reply-To: <405934@nixpkgs.nixlore.dev>
References: <405934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405934#issuecomment-2870478922
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also looking at packaging this and I believe the cause of that error to be that the original src/meson.build doesn't declare icu-uc as a dependency, and therefore it doesn't get linked. Probably works when you build it "normally" but Nix doesn't let it through. Anyway, this patch fixed it for me
```patch
diff --git a/src/meson.build b/src/meson.build
index 36c1ee9..b4bda43 100644
--- a/src/meson.build
+++ b/src/meson.build
@@ -160,6 +160,7 @@ dep_list += [cc.find_library('m', required : false),
 	dependency('exiv2'),
 	dependency('lcms2'),
 	dependency('icu-i18n'),
+	dependency('icu-uc'),
 	dependency('uchardet')]
 window_dep_list += [dependency('libarchive'),
 	dependency('epoxy')]
```

I also packaged the FLIF library if you want to not have to disable that from wu (would still need the meta part)
```nix
{
  stdenv,
  fetchFromGitHub,
  pkg-config,
  libpng,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "libflif";
  version = "0.4";
  src = fetchFromGitHub {
    owner = "FLIF-hub";
    repo = "FLIF";
    rev = "v${finalAttrs.version}";
    hash = "sha256-S2RYno5u50jCgu412yMeXxUoyQzeaCqr8U13XC43y8o=";
  };

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    libpng
  ];

  installPhase = ''
    runHook preInstall

    cd src
    make install-libflif.so PREFIX=$out
    make install-dev PREFIX=$out

    runHook postInstall
  '';

  outputs = [
    "out"
    "dev"
  ];
})
```
