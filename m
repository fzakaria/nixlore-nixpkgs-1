From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps3-disc-dumper: 4.3.6 -> 4.3.9
Date: Mon, 30 Jun 2025 08:21:57 +0000
Message-ID: <421141.c3018240901@nixpkgs.nixlore.dev>
In-Reply-To: <421141@nixpkgs.nixlore.dev>
References: <421141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421141#issuecomment-3018240901
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloading from cache doesn't work for me:
```console
nixpkgs ❯ nix-store -r /nix/store/6c7nr7mzkdv76wqxipgwzfx6km4j6hqx-ps3-disc-dumper-4.3.9 \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-update-cache.nix-community.org/' \
  --option trusted-public-keys '
  nixpkgs-update-cache.nix-community.org-1:U8d6wiQecHUPJFSqHN9GSSmNkmdiFW7GW7WNAnHW0SM=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
don't know how to build these paths:
  /nix/store/6c7nr7mzkdv76wqxipgwzfx6km4j6hqx-ps3-disc-dumper-4.3.9
error: build of '/nix/store/6c7nr7mzkdv76wqxipgwzfx6km4j6hqx-ps3-disc-dumper-4.3.9' failed
```

Building the package times out for some nuget packages (on their status page there's degraded performance for restore, but that update was created 2 months ago and for Pakistan which is not where I'm downloading these from):
```console
LTRData.DiscUtils.OpticalDisk.1.0.57.nupkg>   0     0    0     0    0     0      0      0 --:--:--  0:03:51 --:--:--     0                                                                                        
LTRData.DiscUtils.OpticalDisk.1.0.57.nupkg> curl: (22) The requested URL returned error: 500                                                                                                                      
LTRData.DiscUtils.OpticalDisk.1.0.57.nupkg> Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.                                                                                               
LTRData.DiscUtils.OpticalDisk.1.0.57.nupkg> 100   218    0   218    0     0    231      0 --:--:-- --:--:-- --:--:--   231                                                                                        
LTRData.DiscUtils.OpticalDisk.1.0.57.nupkg> 100 87188  100 87188    0     0  62069      0  0:00:01  0:00:01 --:--:-- 62069  
```
