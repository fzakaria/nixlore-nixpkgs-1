From: "Mx2uller" <Mx2uller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Foldingathome ROCM GPU Support
Date: Sat, 20 Dec 2025 12:18:20 +0000
Message-ID: <304868.c3677778232@nixpkgs.nixlore.dev>
In-Reply-To: <304868@nixpkgs.nixlore.dev>
References: <304868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304868#issuecomment-3677778232
X-GitHub-Login: Mx2uller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, 
not sure if my problem is related to this. I was able to run folding on both  CPU and GPU when running fah-client directly with only this in my config:
```
{ config, pkgs, ... }:
{
  #Enable OpenCl
  hardware.amdgpu.opencl.enable = true;

  #Enable FAH
  environment.systemPackages = [ pkgs.fahclient ];
}
```

but then I found that there is option for foldingathome, but when I enabled it, my WUs were dumped and re downloaded and machine logs outputted errors like this:
`19:35:58:E :WU30:The folding core did not produce any log output. This indicates that the core is not functional on your system. Check for missing libraries or GPU drivers. Make a post about your issue on https://foldingforum.org/ to get more help.
`
I went back to directly running fah-client, but now I tried to find what is the problem when enabling foldingathome option. So I made simple module for folding like this:
```
{ pkgs, lib, config, ... }:

with lib;

let
  cfg = config.services.fah;
in {
  options.services.fah = {
    enable = mkEnableOption "Enable fah service.";    
  };
    
  config = mkIf cfg.enable {
      systemd.services.fah = {
        description = "fah service.";
        wantedBy = [ "multi-user.target"];

        serviceConfig = {
          ExecStart = "${pkgs.fahclient}/bin/fah-client";
          Restart = "on-failure";
        };
      };
  };
}
```
with this I completed 4 WUs on CPU and GPU overnight, so I went and checked foldingathome module to see what it is doing differently. I copied  module to my config directory and then imported it to config. Enabling it  same thing happens, WUs are dumped and then downloaded. By removing  `DynamicUser = true` from `serviceConfig`  I was able to use foldingathome module without errors. I am not knowledgeable about this but according to [this](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html?__goaway_challenge=meta-refresh&__goaway_id=d407625b7c83d7fc0c3b89791c11b4f7&__goaway_referer=https%3A%2F%2Fduckduckgo.com%2F) `DynamicUser = true` created temporary user at runtime for this service, and maybe fah cant run properly under that user. Anyway by removing or commenting out  `DynamicUser = true` foldingathome module became usable on my system.
My system:
```
Operating System: NixOS 25.11
KDE Plasma Version: 6.5.4
KDE Frameworks Version: 6.20.0
Qt Version: 6.10.1
Kernel Version: 6.17.12 (64-bit)
Graphics Platform: Wayland
Processors: 32 × AMD Ryzen 9 5900XT 16-Core Processor
Memory: 32 GiB of RAM (31,2 GiB usable)
Graphics Processor: AMD Radeon Graphics
Manufacturer: ASUS
```
