From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama 0.3.1 option for cuda no longer seems to be invoking the GPU
Date: Mon, 26 Aug 2024 06:38:50 +0000
Message-ID: <333123.c2309443332@nixpkgs.nixlore.dev>
In-Reply-To: <333123@nixpkgs.nixlore.dev>
References: <333123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333123#issuecomment-2309443332
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, sorry I'm about to make this issue way more complex, but I'm using rocm on my 5700xt and the acceleration feature doesn't work either for me. You can see btop is compiled with rocm for gpu support, and I have `nixpkgs.config.rocmSupport` enabled.

[Screencast_20240826_022539.webm](https://github.com/user-attachments/assets/ad5cfb66-6876-4be6-84a7-7836797c69c1)

```nix
{
  services.ollama.enable = true;
  services.ollama.acceleration = "rocm";

  services.open-webui = {
    #    enable = true;
    openFirewall = true;
    port = 8082;
    environment = {
      OLLAMA_API_BASE_URL = "http://127.0.0.1:11434";
      # Disable authentication
      WEBUI_AUTH = "False";
    };
  };
}
```

```
❯ rocm-smi 


=========================================== ROCm System Management Interface ===========================================
===================================================== Concise Info =====================================================
Device  [Model : Revision]    Temp    Power    Partitions      SCLK    MCLK     Fan     Perf  PwrCap       VRAM%  GPU%  
        Name (20 chars)       (Edge)  (Avg)    (Mem, Compute)                                                           
========================================================================================================================
0       [0x1002 : 0xc1]       49.0°C  37.0W    N/A, N/A        800Mhz  875Mhz   29.41%  auto  180.0W        27%   3%    
        0x1002                                                                                                          
1       [0x1002 : 0xcb]       51.0°C  31.165W  N/A, N/A        None    3200Mhz  0%      auto  Unsupported    3%   0%    
        0x1002                                                                                                          
========================================================================================================================
================================================= End of ROCm SMI Log ==================================================
```
```bash
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46, NixOS, 24.05 (Uakari), 24.05.4169.797f7dc49e0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
