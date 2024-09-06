From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is there a reason why NVIDIA has to be loaded on Stage 1?
Date: Fri, 06 Sep 2024 19:04:56 +0000
Message-ID: <340169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340169
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may understand that it's preferable to do it in order to avoid nouveau claiming the accelerators before NV does. (The Arch wiki explains why loading NVIDIA early is helpful)

However, Nouveau is blacklisted, so it seems unnecessary.


My inquiry is due to the fact that all nvidia modules that are loaded on stage 1 may interfere with unl0kr. AMDGPU is confirmed to do so from my testing and I would like to instead have the NVIDIA modules be loaded on stage 2 in order to avoid issues with unl0kr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340169
