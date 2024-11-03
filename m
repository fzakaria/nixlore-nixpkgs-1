From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Sun, 03 Nov 2024 10:32:26 +0000
Message-ID: <326699.c2453376662@nixpkgs.nixlore.dev>
In-Reply-To: <326699@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#issuecomment-2453376662
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any example project similar to what you're compiling here

What I was compiling there was the SDL3 package.

> any […] project […] we could add to passthru.tests? Would probably help in not tripping this for any future dependency changes

I know that `shadps4` needs SDL3, but it's pinning 3.1.2. With the "daily-changing API", not sure if removing the pin would break something. It doesn't have a VM test to check working SDL3 functionality, but one could be written to install & run an open toolchain's hello world example and wait for the text output.

`SDL_EXAMPLES` should build the examples, and `SDL_INSTALL_EXAMPLES` (this is missing an `option()` declaration?, but is being used [here](https://github.com/libsdl-org/SDL/blob/78cc5c173404488d80751af226d1eaf67033bcc4/examples/CMakeLists.txt#L220)) should install them to `$out/libexec/installed-examples/SDL3`. Some of them might have on-screen text, maybe a basic VM test could be written that tries to run one of them & waits for working text rendering? Better than nothing maybe.
