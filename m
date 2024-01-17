From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cosmic Terminal uses software rendering as opposied to GPU rendering
Date: Wed, 17 Jan 2024 18:49:56 +0000
Message-ID: <281423.c1896439125@nixpkgs.nixlore.dev>
In-Reply-To: <281423@nixpkgs.nixlore.dev>
References: <281423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281423#issuecomment-1896439125
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue is this:

```
[2024-01-17T18:46:40Z DEBUG wgpu_core::instance] Instance::new: failed to create Vulkan backend: InstanceError { message: "missing Vulkan entry points", source: Some(LibraryLoadFailure(DlOpen { desc: "libvulkan.so.1: cannot open shared object file: No such file or directory" })) }
[2024-01-17T18:46:40Z DEBUG wgpu_core::instance] Instance::new: failed to create Gl backend: InstanceError { message: "unable to open libEGL", source: Some(Library(DlOpen { desc: "libEGL.so: cannot open shared object file: No such file or directory" })) }
```

Working on fixing it but it seems to be a challenge on NixOS.
