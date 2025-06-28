From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.6.2 -> 1.0.2
Date: Sat, 28 Jun 2025 22:59:54 +0000
Message-ID: <403986.c3016135514@nixpkgs.nixlore.dev>
In-Reply-To: <403986@nixpkgs.nixlore.dev>
References: <403986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403986#issuecomment-3016135514
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although the application runs fine, I now get the following message:
> 
> ```
> [2025-06-28T21:28:40Z ERROR magpie_platform_linux::gpus::vulkan_info] Failed to get Vulkan information: Could not load 'libvulkan.so.1'; libvulkan.so.1: cannot open shared object file: No such file or directory
> ```
> 
> Maybe [_our trick_](https://github.com/NixOS/nixpkgs/pull/403986/files#diff-01b1c46f6025f91126b97040882829fae7c13f6e8a897fa258516f8ba38f8edeR173-R179) needs to be adapted...

`wrapProgram` / `--prefix LD_LIBRARY_PATH` made the trick! No more error.
