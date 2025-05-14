From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Remove built-in composable_kernel headers search path
Date: Wed, 14 May 2025 09:46:57 +0000
Message-ID: <406716.c2879545131@nixpkgs.nixlore.dev>
In-Reply-To: <406716@nixpkgs.nixlore.dev>
References: <406716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406716#issuecomment-2879545131
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run into this error while building using nixpkgs-review:
```
ck/utility/amd_buffer_addressing.hpp:32:48: error: use of undeclared identifier 'CK_BUFFER_RESOURCE_3RD_DWORD'
```

It looks like this issue: https://github.com/ROCm/composable_kernel/issues/775

What should be better to do?
1. Create new PR for composable_kernel to apply [these patches](https://github.com/ROCm/composable_kernel/issues/775#issuecomment-2725632592);
2. Try to disable gfx1010 from build targets.
