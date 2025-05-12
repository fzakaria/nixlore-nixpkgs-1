From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed-odyssey-materials-helper: 2.156 -> 2.173
Date: Mon, 12 May 2025 10:24:34 +0000
Message-ID: <402566.c2871967206@nixpkgs.nixlore.dev>
In-Reply-To: <402566@nixpkgs.nixlore.dev>
References: <402566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402566#issuecomment-2871967206
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have figured out why it doesn't build on aarch64. The `javafx` dependencies have a seperate aarch64 version. Therefore a seperate lockfile would be needed for aarch64. A passthru.updateScript that can create both lockfiles on a single machine would also be needed otherwise updating would be annoying. However I haven't found a way to do that so I marked the package as only supporting `x86_64-linux` (for now)
