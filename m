From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: big opengl cleanups
Date: Sun, 16 Jun 2024 20:59:11 +0000
Message-ID: <320228.c2171880923@nixpkgs.nixlore.dev>
In-Reply-To: <320228@nixpkgs.nixlore.dev>
References: <320228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320228#issuecomment-2171880923
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea would be to have `hardware.drivers.vulkan`, `hardware.drivers.opengl` etc. which would make it quite obvious which drivers there are. Even non-nerdy people use the term "drivers" to refer to this software component. If they typed "vulkan drivers nvidia" into search.nixos.org, I believe they'd find the correct option.

I also take issue with `graphics` though, especially as many signs point to more task-specific accelerator hardware in the future that has nothing to do with graphical processing.   
I'd find enabling drivers for a compression accelerator via `hardware.graphics` equally confusing as configuring Vulkan via `hardware.opengl`. Let's not repeat that mistake.

I agree that `accelerator` is much to technical of a term but I simply know of no better term that is neutral with respect to the task being carried out.

Additionally, uninformed users should never need to be touching these. A typical desktop user for instance should only have to enable a desktop session and/or Steam and those would in turn enable the accelerator APIs typically required for those use-cases.  
Anyone who does need to touch these manually ought to learn some terminology. I think that's a reasonable ask.

I won't block on this as this is already an improvement over the status quo and I've clearly not found the priority to produce code for my preferred options API but please consider my design choices and why I made them.
