From: "arbv" <arbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp (with vulkanSupport = true)
Date: Sun, 27 Jul 2025 19:44:00 +0000
Message-ID: <409284.c3124686782@nixpkgs.nixlore.dev>
In-Reply-To: <409284@nixpkgs.nixlore.dev>
References: <409284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409284#issuecomment-3124686782
X-GitHub-Login: arbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Cool, thanks!

For now it seems that just the following is enough to fix the build:

```
index b97e7bf9..9cdc62a4 100644
--- a/ggml/src/ggml-vulkan/CMakeLists.txt
+++ b/ggml/src/ggml-vulkan/CMakeLists.txt
@@ -70,12 +70,6 @@ if (Vulkan_FOUND)
         "GGML_VULKAN_INTEGER_DOT_GLSLC_SUPPORT"
     )
 
-    test_shader_extension_support(
-        "GL_EXT_bfloat16"
-        "${CMAKE_CURRENT_SOURCE_DIR}/vulkan-shaders/test_bfloat16_support.comp"
-        "GGML_VULKAN_BFLOAT16_GLSLC_SUPPORT"
-    )
-
     target_link_libraries(ggml-vulkan PRIVATE Vulkan::Vulkan)
     target_include_directories(ggml-vulkan PRIVATE ${CMAKE_CURRENT_BINARY_DIR})
 
```

And this is what I have in overlays:

```
  # llama.cpp with vulkan support
  (self: super: {
    llama-cpp-vulkan = (super.llama-cpp.override {
      vulkanSupport = true;
    }).overrideAttrs (oldAttrs: {
      patches = (oldAttrs.patches or [ ]) ++ [
        ./nixpkgs-overlays/llama-cpp-vulkan.patch
      ];
    });
  })

```
