From: "mayjs" <mayjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: Incomplete photo export in darktable-cli without OpenCL
Date: Sat, 31 May 2025 08:25:38 +0000
Message-ID: <403954.c2924667668@nixpkgs.nixlore.dev>
In-Reply-To: <403954@nixpkgs.nixlore.dev>
References: <403954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403954#issuecomment-2924667668
X-GitHub-Login: mayjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paperdigits just a quick update, we have identified the root cause in darktable.
Apparently, for `darktable-cli` on NixOS, [OpenMP dynamic thread number adjustment](https://www.openmp.org/spec-html/5.0/openmpsu30.html#x49-670002.5.1) is allowed, resulting in some parallel for loops running in less threads than expected.
A PR to fix this by making the code not rely on the number of threads was merged yesterday and I think there is going to be an additional change to ensure that all darktable executables explicitly disable dynamic thread number adjustment.

Whether dynamic thread number adjustment is enabled or disabled by default is up to the implementation, which explains the differences between platforms and also means that all programs that require a fixed amount of threads must disable it explicitly.
However, I do wonder why this appears to be enabled by default on NixOS while it's disabled by default on other platforms that are also using GCC. If this is something specific to NixOS, it might also cause failures in other programs.
 
For reference, this is the comment where I originally found the issue:
https://github.com/darktable-org/darktable/issues/18127#issuecomment-2921643856
