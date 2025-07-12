From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sanitiseHeaderPathsHook: init
Date: Sat, 12 Jul 2025 21:41:42 +0000
Message-ID: <418819.c3066069863@nixpkgs.nixlore.dev>
In-Reply-To: <418819@nixpkgs.nixlore.dev>
References: <418819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418819#issuecomment-3066069863
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this breaks using gdb on code inlined from templates, as the source file is mangled to /nix/store/eeee....
wouid you be open to modify the logic to make the store path uppercase ? then nixseparatedebuginfod can unmangle it when serving the source. This logic has already been applied in https://github.com/NixOS/nixpkgs/pull/279455 to a gcc patch introduced by @trofi. @trofi also has experimented with the -fmacro-prefix-map approach, maybe they have some insight to share. Also I wonder why the gcc patch is not sufficient for your purpose.
