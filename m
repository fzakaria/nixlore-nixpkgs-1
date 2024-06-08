From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/amdvlk: init module
Date: Sat, 08 Jun 2024 04:36:32 +0000
Message-ID: <318175.c2155804811@nixpkgs.nixlore.dev>
In-Reply-To: <318175@nixpkgs.nixlore.dev>
References: <318175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318175#issuecomment-2155804811
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  hardware.amdgpu.amdvlk.enable = true;
  hardware.amdgpu.amdvlk.settings = {
    AllowVkPipelineCachingToDisk = 1;
    ShaderCacheMode = 1;
    IFH = 0;
    EnableVmAlwaysValid = 1;
    IdleAfterSubmitGpuMask = 1;
  };
```

Example output:-
```
❯  cat /etc/amd/amdVulkanSettings.cfg         
AllowVkPipelineCachingToDisk,1
EnableVmAlwaysValid,1
IFH,0
IdleAfterSubmitGpuMask,1
ShaderCacheMode,1
```
