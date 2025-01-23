From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: out-of-tree modules failing to build on Linux 6.13
Date: Thu, 23 Jan 2025 05:08:22 +0000
Message-ID: <375605.c2608868500@nixpkgs.nixlore.dev>
In-Reply-To: <375605@nixpkgs.nixlore.dev>
References: <375605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375605#issuecomment-2608868500
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `"KBUILD_OUTPUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"` to `makeFlags` in the affected kernel modules also fixes the issue. Adding this to every module might be the way to go but we might need to guard it for 6.13+ only. Maybe we should add this to the kernel's `makeFlags` since they are generally added via `kernel.makeFlags` to the `makeFlags` of out of tree modules.
