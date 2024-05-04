From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mangohud: Failed to initialize PMU! (Permission denied)
Date: Sat, 04 May 2024 14:33:15 +0000
Message-ID: <309034.c2094222893@nixpkgs.nixlore.dev>
In-Reply-To: <309034@nixpkgs.nixlore.dev>
References: <309034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309034#issuecomment-2094222893
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to get this working 😊:

```nix
{
  security.wrappers.intel_gpu_top = {
    source = "${pkgs.intel-gpu-tools}/bin/intel_gpu_top";
    capabilities = "cap_perfmon+ep";
    owner = "root";
    group = "root";
  };
}
```

Before | After 
----------|---------
![image](https://github.com/NixOS/nixpkgs/assets/382041/8e6546e6-d947-4fb6-a7c0-d079d18badd2) | ![image](https://github.com/NixOS/nixpkgs/assets/382041/83ebd86d-ba95-41fe-92f6-e06f1b5c1e32)



Now just need to add this to a new module.
