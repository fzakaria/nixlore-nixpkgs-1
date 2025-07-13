From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tracy: 0.11.1 -> 0.12.1
Date: Sun, 13 Jul 2025 10:39:26 +0000
Message-ID: <417618.c3066949553@nixpkgs.nixlore.dev>
In-Reply-To: <417618@nixpkgs.nixlore.dev>
References: <417618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417618#issuecomment-3066949553
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it looks like the CPM hashing thing is a bit fragile at the moment:
When trying to build this patch on a current nixpkgs version I had to adjust the hashes for `imgui` and `ppqsort`. The hashed value currently contains a full path to `${PATCH_EXECUTABLE}` like this:
```python
"GIT_REPOSITORY;https://github.com/ocornut/imgui.git;GIT_TAG;v1.91.9b-docking;PATCH_COMMAND;/nix/store/c9xmgszbf6i4dfq9r953khk9d7fdqigw-patch-2.8/bin/patch;-p1;<;/build/source/cmake/imgui-emscripten.patch;&&;/nix/store/c9xmgszbf6i4dfq9r953khk9d7fdqigw-patch-2.8/bin/patch;-p1;<;/build/source/cmake/imgui-loader.patch".
```
I'm not familiar enough with CMake/CPM to suggest the fix here but after adjusting the hashes `tracy` built and worked nicely. :slightly_smiling_face:
