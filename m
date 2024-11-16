From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0
Date: Sat, 16 Nov 2024 17:18:55 +0000
Message-ID: <356497.rc1845110075@nixpkgs.nixlore.dev>
In-Reply-To: <356497@nixpkgs.nixlore.dev>
References: <356497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356497#discussion_r1845110075
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vulkan/vulkanapi-paths.patch b/pkgs/development/python-modules/vulkan/vulkanapi-paths.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/vulkan/_vulkan.py
> ++++ b/vulkan/_vulkan.py
> +@@ -100,7 +100,7 @@ _cast_ptr = _cast_ptr3 if PY3 else _cast_ptr2
> + 
> + 
> + # Load SDK
> +-_lib_names = ('libvulkan.so.1', 'vulkan-1.dll', 'libvulkan.dylib')
> ++_lib_names = ('@vulkan_loader@/lib/libvulkan.so.1', 'vulkan-1.dll', 'libvulkan.dylib')

My solution is probably better as this does not address compatibility issues it may have on macOS
