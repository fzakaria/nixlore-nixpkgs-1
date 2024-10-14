From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lowdown: add flag to disable the Darwin sandbox
Date: Mon, 14 Oct 2024 22:08:08 +0000
Message-ID: <346945.c2412417281@nixpkgs.nixlore.dev>
In-Reply-To: <346945@nixpkgs.nixlore.dev>
References: <346945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346945#issuecomment-2412417281
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lf- Sorry, I should have sent a change to the Lix `flake.nix`. However, it’s easy to fix, as you can see from the diff to the Lix and Nix expressions in this PR; `lowdown` already has to be listed separately for build‐ and runtime due to cross‐compilation, so the solution is to simply use `lowdown-unsandboxed` in `nativeBuildInputs` and `lowdown` in `buildInputs`. If you do that, there should be no issues, given that the Nixpkgs channel has advanced fine after this PR. I don’t think patching the upstream code to silently be less secure when sandbox fails to be created is a good idea for maintainability or security.
