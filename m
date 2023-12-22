From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opt-hardware.opengl.driSupport Does Not Set Vulkan ICD Filenames
Date: Fri, 22 Dec 2023 10:14:25 +0000
Message-ID: <276021.c1867500960@nixpkgs.nixlore.dev>
In-Reply-To: <276021@nixpkgs.nixlore.dev>
References: <276021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276021#issuecomment-1867500960
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning is harmless, that is simply the result of having multiple Vulkan drivers on a system. This is also why setting that variable globally doesn't work, because some systems have more than 1 Vulkan driver that is dynamically selected at runtime.

The chromium issue is related to the fact that chromium ships its own non-patched vulkan-loader, and since we don't have configuration files in their standard locations this does not work.
I **believe** that it should be possible to substitute that library directly with our own version since it appears to just be an unmodified release.
