From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong cpu assumptions for x86_64-linux
Date: Sat, 07 Dec 2024 11:46:34 +0000
Message-ID: <362784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362784
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated to 24.11 and I've seen a program (openai-whisper-cpp) lacks SSE, SSE2, AVX, AVX2 support.

Then I found that the lib.systems.elaborate makes completely wrong assumptions for x86_64 that reduce the performance. SSE and SSE2 are *mandatory* for x86_64 and they are not enabled.

One could even discuss even if we can expect SSE3, SSE4, ... AVX or AVX2 present in x86_64-linux binaries. But at least SSE2 should be enabled in nixpkgs `localSystem`.

Versions of x86-64:
https://en.wikipedia.org/wiki/X86-64#Microarchitecture_levels

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362784
