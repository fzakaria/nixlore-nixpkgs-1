From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lowdown: add flag to disable the Darwin sandbox
Date: Mon, 14 Oct 2024 22:39:26 +0000
Message-ID: <346945.c2412457662@nixpkgs.nixlore.dev>
In-Reply-To: <346945@nixpkgs.nixlore.dev>
References: <346945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346945#issuecomment-2412457662
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We *could* make it so that `lowdown-unsandboxed` still tries to initialize the sandbox and fails gracefully, to improve the situation for unsandboxed Nix builds. I just didn’t bother doing it here, as this never worsens the security properties compared to before this PR, and it needed fixing for the Darwin rework anyway, but I’d be happy to review. It’d still be necessary to use `lowdown-unsandboxed` in `nativebuildInputs`.

Edit: Actually, this is a waste of time because I forgot that even “unsandboxed” builds use `sandbox-exec`.
