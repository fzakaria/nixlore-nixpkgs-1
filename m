From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama,llama-cpp: update ollama and fix llama-cpp shared libs on darwin
Date: Fri, 16 Feb 2024 04:51:09 +0000
Message-ID: <289165.c1947753619@nixpkgs.nixlore.dev>
In-Reply-To: <289165@nixpkgs.nixlore.dev>
References: <289165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289165#issuecomment-1947753619
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This approach would require moving some of the custom / generated build process into our postBuild (to get the right libext_server with the right dependencies, everything else works fine). That may be as much pain to maintain as multiple builds in the other PR. But that one at least is closer to working right now.

If this is addressed upstream (https://github.com/ollama/ollama/issues/2534) we could revisit it again. Having a clean "ext_server" as one of llama.cpp examples would make it way easier.
