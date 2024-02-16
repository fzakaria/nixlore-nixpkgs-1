From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 04:28:26 +0000
Message-ID: <289108.c1947739038@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947739038
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Replacing the whole thing ... will cause conflicts if upstream changes anything.

@viraptor That's the point. If upstream changes the build script enough to break the patches, then I should create new patches after carefully inspecting the new version of the build script for correct, intended behavior, instead of letting potentially outdated patches apply.

For example, notice how the build script says:
`ollama/llm/generate/gen_common.sh` -> "apply temporary patches until fix is upstream".
This implies that future versions of the build script will no longer apply certain patches, though may apply others instead.

As an avid rust enjoyer, I like the compiler/computer telling me when something that I assumed would be true has changed, and that I should fix it (such as a major update to a library).

I value correctness above all else (though efficiency/performance is a close second).
