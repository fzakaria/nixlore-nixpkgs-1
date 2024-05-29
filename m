From: "Hunkarada" <Hunkarada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unity3d misses vulkan-loader lib
Date: Wed, 29 May 2024 19:54:31 +0000
Message-ID: <315708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315708
X-GitHub-Login: Hunkarada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I wanted to use unity3d (untiyhub package) with vulkan rendering api, it throw error about unsupported device, and unity used opengl 4.5 for rendering. After adding
 `unityhub.override {
 extraPkgs = pkgs: [pkgs.vulkan-loader]; }`
to my system package list, everything works as intended.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install unityhub
2. create new project with hdrp support
3. see error about unsupported api
4. change player settings to use vulkan instead of opengl
5. nothing changes
6. add vulkan-loader as extraPkgs
7. everything works as intended

### Expected behavior
Vulkan api should work in unityhub

PS: Currently, I don't know, needs unity3d any other vulkan-related packages for creating games or not. Needs testing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315708
