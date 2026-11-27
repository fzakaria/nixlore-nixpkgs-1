From: "patrikzudel" <patrikzudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration for Chromium fails while Vulkan and VA-API are available
Date: Fri, 27 Nov 2026 22:13:52 +0000
Message-ID: <299773.c7229142419@nixpkgs.nixlore.dev>
In-Reply-To: <299773@nixpkgs.nixlore.dev>
References: <299773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299773#issuecomment-7229142419
X-GitHub-Login: patrikzudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 26.05 with Chromium `154.0.8037.92` and an RTX 3080 (driver `595.71.05`), `vulkaninfo` found the GPU. Dawn logged `vkCreateInstance: Found no drivers!`.

This overlay restored hardware WebGPU with the GPU sandbox enabled and no unsafe flags. 

@emilylange @networkException  does this look like a fix worth submitting to nixpkgs? I've never done it before so if you'd be able to include it in the package it'd be awesome! Thank you

```nix
_final: prev: {
  chromium = prev.chromium.override {
    newScope = scope: prev.newScope (scope // {
      mkChromiumDerivation = args:
        (scope.mkChromiumDerivation args).overrideAttrs (old: {
          postPatch = (old.postPatch or "") + ''
            substituteInPlace content/common/gpu_pre_sandbox_hook_linux.cc \
              --replace-fail '"/etc/vulkan/icd.d"};' \
                '"/etc/vulkan/icd.d", "${prev.addDriverRunpath.driverLink}/share/vulkan/icd.d"};'
          '';
        });
    });
  };
}
```
