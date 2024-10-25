From: "cublae" <cublae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: UpdateUI: skip show logodlmopen steamui.so failed: /lib32/libcairo.so.2: undefined symbol: pixman_image_set_dither
Date: Fri, 25 Oct 2024 18:22:22 +0000
Message-ID: <351023.c2438542589@nixpkgs.nixlore.dev>
In-Reply-To: <351023@nixpkgs.nixlore.dev>
References: <351023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351023#issuecomment-2438542589
X-GitHub-Login: cublae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my gpu configuration 
```nix
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = (with pkgs; [
        libva
        vaapiVdpau
        libvdpau-va-gl
      ]) ++ lib.lists.optionals (gpuvars.type == "nvidia") (with pkgs; [
        nvidia-vaapi-driver
      ]);
      extraPackages32 = (with pkgs.pkgsi686Linux; [
        vaapiVdpau
        libvdpau-va-gl
      ]) ++ lib.lists.optionals (gpuvars.type == "nvidia") (with pkgs; [
        nvidia-vaapi-driver
      ]);
    };
  } // lib.optionalAttrs (gpuvars.type == "nvidia") {
    nvidia = {
      open = true;
      nvidiaSettings = true;
      modesetting.enable = true;
      forceFullCompositionPipeline = true;
      powerManagement.enable = true;
      nvidiaPersistenced = false;
      package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
        version = "565.57.01";
        sha256_64bit = "sha256-buvpTlheOF6IBPWnQVLfQUiHv4GcwhvZW3Ks0PsYLHo=";
        openSha256 = "sha256-/tM3n9huz1MTE6KKtTCBglBMBGGL/GOHi5ZSUag4zXA=";
        settingsSha256 = "sha256-H7uEe34LdmUFcMcS6bz7sbpYhg9zPCb/5AmZZFTx1QA=";
        persistencedSha256 = lib.fakeSha256;
        sha256_aarch64 = lib.fakeSha256;
      };
    };
  };
