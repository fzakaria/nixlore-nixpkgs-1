From: "414owen" <414owen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12.compiler-rt: fix symlink conflict on darwin
Date: Sun, 16 Jun 2024 10:59:21 +0000
Message-ID: <320106.c2171434051@nixpkgs.nixlore.dev>
In-Reply-To: <320106@nixpkgs.nixlore.dev>
References: <320106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320106#issuecomment-2171434051
X-GitHub-Login: 414owen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy I'm able to build `llvmPackages_13.compiler-rt-libc` just fine. So this seems to only affect llvm 12. I've checked out the 13.x branch of llvm-project, and it seems to have a slightly different stanza in its CMakeLists.

As to why cmake refuses to overwrite symlinks with new ones on MacOS, but not linux, I couldn't tell you. Maybe this case isn't even hit on linux, for some reason.

I don't really know why that stanza is executed twice. Maybe it's a simple as that cmake file is imported by multiple other cmake files?

I can confirm that this patch fixes the build, and I know enough CMake to know that you should always specify the dependencies of a custom command.
