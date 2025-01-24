From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: add ROCm and Vulkan support, rename from openai-whisper-cpp
Date: Fri, 24 Jan 2025 08:30:55 +0000
Message-ID: <365033.rc1928317727@nixpkgs.nixlore.dev>
In-Reply-To: <365033.patch.89de5a96e49a@nixpkgs.nixlore.dev>
References: <365033@nixpkgs.nixlore.dev> <365033.patch.89de5a96e49a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365033#discussion_r1928317727
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -40,74 +88,112 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> -    runHook postInstall
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/whisper-cpp --help >/dev/null
> +    runHook postInstallCheck
>    '';

If the package implements `--version`, you could replace this with
```nix
nativeInstallCheckInputs = [
  versionCheckHook
];
versionCheckProgramArg = [ "--version" ];
```
