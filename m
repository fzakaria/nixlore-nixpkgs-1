From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Tue, 02 Jul 2024 22:47:02 +0000
Message-ID: <272380.c2204604571@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2204604571
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The results of my check are as follows:

- Basically all the packages build fine for Darwin with the sandbox off. With sandbox, YMMV - however I've now enabled local networking in all Darwin-supported packages, so it should be fine
- Ghidra didn't build because its Gradle code for MacOS puts some files at the directory pointed at by the user.home Java property (this is different from the HOME env var), and it's set to /var/empty by default. Fixed with `gradleFlagsArray+=("-Duser.home=$NIX_BUILD_TOP/home")` in preBuild.
- Corretto didn't build because it didn't build before, I can theoretically get it to work but it doesn't seem that easy as the code makes quite a few assumptions about where the SDK and frameworks are located, and has an entire autoconf infrastructure that's dormant on Linux but is necessary on MacOS. Anyway, darwin isn't even in its `platforms`, so I'm not sure why Nix doesn't complain about me trying to build it. I did uncover an issue there - the derivation didn't run the configure phase, so the setup hook couldn't set the Gradle options, that's fixed now by running the Gradle configure hook in preBuild.
