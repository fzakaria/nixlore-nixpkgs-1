From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qmplay2-qt6
Date: Thu, 24 Apr 2025 10:07:05 +0000
Message-ID: <401382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401382
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Try to build `qmplay2`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

Hydra search isn't working, as per usual

### Relevant log output

```console
❯ nix profile install nixpkgs#qmplay2
error: builder for '/nix/store/0y8954jfpdkyafb31pxfkn7j65ziwi59-qmplay2-qt6-24.06.16.drv' failed with exit code 1;
       last 25 log lines:
       >       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/xwhkngnns6ax8fgl7igdd6pqwkav9n5b-vulkan-headers-1.4.309.0/include/vulkan/vulkan_hpp_macros.hpp:266:57: note: 'vk::detail::defaultDispatchLoaderDynamic' declared here
       >   266 |     extern VULKAN_HPP_STORAGE_API DispatchLoaderDynamic defaultDispatchLoaderDynamic;
       >       |                                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/src/qmvk/AbstractInstance.cpp: In static member function 'static uint32_t QmVk::AbstractInstance::version()':
       > /build/source/src/qmvk/AbstractInstance.cpp:55:13: error: 'defaultDispatchLoaderDynamic' is not a member of 'vk'; did you mean 'vk::detail::defaultDispatchLoaderDynamic'?
       >    55 |     if (vk::defaultDispatchLoaderDynamic.vkEnumerateInstanceVersion)
       >       |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/xwhkngnns6ax8fgl7igdd6pqwkav9n5b-vulkan-headers-1.4.309.0/include/vulkan/vulkan_hpp_macros.hpp:266:57: note: 'vk::detail::defaultDispatchLoaderDynamic' declared here
       >   266 |     extern VULKAN_HPP_STORAGE_API DispatchLoaderDynamic defaultDispatchLoaderDynamic;
       >       |                                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/src/qmvk/AbstractInstance.cpp:56:13: error: 'defaultDispatchLoaderDynamic' is not a member of 'vk'; did you mean 'vk::detail::defaultDispatchLoaderDynamic'?
       >    56 |         vk::defaultDispatchLoaderDynamic.vkEnumerateInstanceVersion(&ver);
       >       |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/xwhkngnns6ax8fgl7igdd6pqwkav9n5b-vulkan-headers-1.4.309.0/include/vulkan/vulkan_hpp_macros.hpp:266:57: note: 'vk::detail::defaultDispatchLoaderDynamic' declared here
       >   266 |     extern VULKAN_HPP_STORAGE_API DispatchLoaderDynamic defaultDispatchLoaderDynamic;
       >       |                                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > [12/350] Building CXX object src/qmvk/CMakeFiles/QmVk.dir/BufferView.cpp.o
       > [13/350] Building CXX object src/qmvk/CMakeFiles/QmVk.dir/DescriptorPool.cpp.o
       > [14/350] Building CXX object src/qmvk/CMakeFiles/QmVk.dir/Buffer.cpp.o
       > [15/350] Building CXX object src/qmvk/CMakeFiles/QmVk.dir/ComputePipeline.cpp.o
       > [16/350] Building CXX object src/qmvk/CMakeFiles/QmVk.dir/DescriptorSet.cpp.o
       > [17/350] Building CXX object src/qmvk/CMakeFiles/QmVk.dir/CommandBuffer.cpp.o
       > [18/350] Building CXX object src/qmvk/CMakeFiles/QmVk.dir/DescriptorSetLayout.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/0y8954jfpdkyafb31pxfkn7j65ziwi59-qmplay2-qt6-24.06.16.drv
```

### Additional context

_No response_

### System metadata

❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250417.b024ced`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/isfbldda5j8j6x3nbv1zim0c0dpf90v8-source`

### Notify maintainers

@kashw2

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401382
