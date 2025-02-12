From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mangohud: 0.7.2 -> 0.8.0
Date: Wed, 12 Feb 2025 16:44:11 +0000
Message-ID: <381317.c2654282225@nixpkgs.nixlore.dev>
In-Reply-To: <381317@nixpkgs.nixlore.dev>
References: <381317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381317#issuecomment-2654282225
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works fine with Vulkan (including DXVK & VKD3D) programs, but OpenGL doesn't work.
> 
> I have tested `glxgears` and Minecraft, neither have `mangohud` working.

Strange, OpenGL and Vulkan are both working for me (although, I'm statically linking `spdlog` so I can run it on an older version of NixOS)

```
XDG_DATA_DIRS= nix shell .#mangohud .#mesa-demos -c sh -c 'mangohud glxgears & mangohud vkgears'
```

![image](https://github.com/user-attachments/assets/a4a9cb9f-ff87-481d-be9f-e66dbf97c03e)

Are you getting any related errors? (also just in case you don't know, the `MANGOHUD=1` environment variable is only used by the Vulkan layer)
