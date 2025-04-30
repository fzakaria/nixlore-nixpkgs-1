From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Wed, 30 Apr 2025 19:27:37 +0000
Message-ID: <402787.rc2069317248@nixpkgs.nixlore.dev>
In-Reply-To: <402787.patch.5bbe55d514bb@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.patch.5bbe55d514bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2069317248
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webrtc-audio-processing/package.nix b/pkgs/by-name/we/webrtc-audio-processing/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  mesonFlags = lib.lists.optional (!stdenv.hostPlatform.isAarch64) "-Dneon=disabled";
> +
> +  meta = {
> +    homepage = "https://www.freedesktop.org/software/pulseaudio/webrtc-audio-processing";
> +    description = "More Linux packaging friendly copy of the AudioProcessing module from the WebRTC project";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ fzdslr ];

Sorry, should have put this before.

Should probably add the pkgconfig stuff just for smoke-testing

```suggestion
  passthru.tests.pkg-config = testers.hasPkgsConfigModules {
    packages = finalAttrs.finalPackage;
    versionCheck = true;
  };
    
  meta = {
    homepage = "https://www.freedesktop.org/software/pulseaudio/webrtc-audio-processing";
    description = "More Linux packaging friendly copy of the AudioProcessing module from the WebRTC project";
    pkgConfigModules = [ "webrtc-audio-processing" ];
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ fzdslr ];
```
