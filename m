From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: Package Valgrind suppression files in non-dev package
Date: Sat, 28 Sep 2024 22:20:46 +0000
Message-ID: <345182.c2381010197@nixpkgs.nixlore.dev>
In-Reply-To: <345182@nixpkgs.nixlore.dev>
References: <345182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345182#issuecomment-2381010197
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the contribution. Do you have reference for the suppression files needing to be in `datadir`? Especially when it is in a subdirectory so valgrind would probably not be able to discover it there. `glib-2.0.pc` actually contains `glib_valgrind_suppressions` variable but it is broken because the build script generating it has no idea we are moving the suppression file. We need to patch that. The gdb files were moved in https://github.com/NixOS/nixpkgs/pull/310856 because they specifically did not work in `dev` output.
