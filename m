From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] airwin2rack: init at 2.13.0
Date: Sat, 25 Jan 2025 13:23:36 +0000
Message-ID: <371759.rc1929542040@nixpkgs.nixlore.dev>
In-Reply-To: <371759.patch.3522a939572a@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev> <371759.patch.3522a939572a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759#discussion_r1929542040
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +  cmakeFlags =
> +    [
> +      (lib.cmakeBool "BUILD_JUCE_PLUGIN" true)
> +      (lib.cmakeBool "USE_JUCE_PROGRAMS" true)
> +    ]
> +    ++ lib.optionals enableVCVRack [
> +      (lib.cmakeBool "BUILD_RACK_PLUGIN" true)
> +      "-DRACK_SDK_DIR=${vcvRackSdk}"

FYI, this should work as well
```suggestion
      (lib.cmakeFeature "RACK_SDK_DIR" "${vcvRackSdk}")
```
