From: "mpleune-prattmiller" <mpleune-prattmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv4: Cross-compilation fails to generate Python bindings due to missing CMake flags
Date: Mon, 13 Apr 2026 15:43:18 +0000
Message-ID: <342044.c4237711296@nixpkgs.nixlore.dev>
In-Reply-To: <342044@nixpkgs.nixlore.dev>
References: <342044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342044#issuecomment-4237711296
X-GitHub-Login: mpleune-prattmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had to add `"-DPYTHON_EXECUTABLE=${python-self.python.pythonOnBuildForHost.interpreter}"` or my opencv's cmake phase would pick the target python instead of build. That lets compile succeed, but then I still get a fail because the python commands in postInstall also resolve to the target interpreter...
