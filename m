From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Sun, 18 Feb 2024 21:42:52 +0000
Message-ID: <289108.c1951454019@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1951454019
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My approach would be to fork ollama to skip building llama.cpp and bypass that runtime logic for selecting the correct version of llama.cpp.

I would implement this by adding an environment variable as an input to the ollama build which can point to a prebuilt llama.cpp.
If the environment variable is unset the build proceeds as normal.
If the environment variable is set, it enacts the changes described above at build time, which should be enough to make it build in nixpkgs.

Now for actually getting that merged in nixpkgs I would create a patch from that fork. If there were any changes to llama.cpp which ollama needs, I would make those into patches for llama.cpp which I would apply with an override.

Now at the same time as turning that fork into patches, I would also create a PR to try to upstream those changes to ollama. I suspect that they would be useful for the ollama project as well, since if they ever decide to switch to offering different builds for different accelerators they can easily do that with such an environment variable. I think that this would be much less of a headache for them to maintain.
Maybe with llama.cp supporting so many different backends, they change their minds at some point and start providing different builds for each supported backend. They can easily do that with by building binaries that link different versions of ollama.

If ollama accepts the changes from the PR, then the patch is not/no longer needed.
The thing that I am least confident about in this explanation is the environment variable aspect, because I don't know how the Go build system best accepts inputs like that. I have done very similar things with Rust, Gradle and Python builds, but never Go.

PS: @abysssol I think its great that you created a flake for this, and I know you were encouraged to contribute that here, and I think we are lucky to have you. If you feel overwhelmed by the process or you have any issues we can help you with, continue to let us know. You do not owe any of us any work, and I hope you keep having fun working on this PR. This is really not an easy first contribution at all so it's completely understandable if you don't get what I'm saying and I'm happy to clarify.
