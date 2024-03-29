From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: setup hook to fix dylib references
Date: Fri, 29 Mar 2024 20:08:54 +0000
Message-ID: <299088.c2027690167@nixpkgs.nixlore.dev>
In-Reply-To: <299088@nixpkgs.nixlore.dev>
References: <299088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299088#issuecomment-2027690167
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should probably be in the `by-name` namespace rather than under `os-specific/darwin`. If not there, then probably `build-support/setup-hooks`.

Interesting--can you expound on this for my info? I thought darwin-specific stuff should go under os-specific/darwin. If not, then I'm not sure what the point of that scope is in the first place. Is it obsolete?

> Otherwise, is there some clarification on what issue this change is addressing? There’s a couple of different conversations happening, so I’m not sure what direction this is going to take. If an `autoPatchMachoHook` is added, will it support the same features/options as `autoPatchelfHook`?

As the PR currently stands, it's only one extra setup hook called `darwin.fixDylibReferences`. The description of what it does is in the comments, and to see it in action I've updated one package (`mupdf`) to use it, so you can see what it would look like.

But @wegank brought up the idea of not adding a separate setuphook, but instead merging it with the existing `fixDarwinDylibNames` setuphook (that hook is about fixing the libraries themselves), and calling the resulting hook `autoPatchMachoHook`. That's all that's been happening so far.

Context about the existing  `fixDarwinDylibNames` hook (which I didn't change at all here): as I understand it: a dylib is aware of its own "name", which can be the full absolute path, or just the filename. When the dynamic linker tries to link a library, it will only accept a library whose own name matches exactly how it was referenced: if you try to link a library by specifying an absolute path, it must have its own "name" set to the absolute path, as well, or it won't match. Obviously in Nix we want to use absolute paths, so we have this hook which automatically executes during fixupPhase to find any freshly built dynlib which refers to itself by bare filename instead of absolute path, and changes that to be the absolute path. <-- I think this is what it does but please correct me if I'm wrong.
