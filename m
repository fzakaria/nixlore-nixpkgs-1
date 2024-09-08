From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-laptop-kmod: 0-unstable-2024-01-02 -> 0-unstable-2024-09-15
Date: Sun, 08 Sep 2024 18:38:36 +0000
Message-ID: <335482.c2336783104@nixpkgs.nixlore.dev>
In-Reply-To: <335482@nixpkgs.nixlore.dev>
References: <335482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335482#issuecomment-2336783104
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so versions before 6.1 will not build since they use the old function name

I see a few options here:
* Create an issue/MR for the upstream module to handle different kernel-versions differently like sysdig e.g. does (https://github.com/falcosecurity/libs/blob/master/driver/main.c#L1652 - not a C developer not sure if LINUX_VERSION_CODE and KERNEL_VERSION stuff is custom or builtin)
* Create a patch for the latest code that uses the old function and only include the patch based on the kernel-version in nix (should still open an upstream-issue and reference it in a comment)
* Least favorite option: Create two packages one legacy that stays on the latest v5-kernel compatible version and the main one that gets marked broken for versions below 6.1
