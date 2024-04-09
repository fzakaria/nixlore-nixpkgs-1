From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Tue, 09 Apr 2024 07:53:37 +0000
Message-ID: <302300.c2044370561@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-2044370561
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has the impact on the size been measured for the kernel modules

fwiw the stage1 modules-shrunk is 7.6M (xz) vs 9.4M (zstd) on my laptop.
the `kernel-modules` path of the same machine is 305M (xz) vs 339M (zstd).

Currently preparing a patch that provides zstd compression of the firmware. Here we have 492.6M (zstd) vs 440.3M (xz) though I'm playing around with different levels here.

Will probably document the exact impact in the commit message and perhaps also in the release notes.
