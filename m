From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Sat, 02 Mar 2024 14:55:56 +0000
Message-ID: <289108.c1974821937@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1974821937
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada yes, that sounds exactly like what I was imagining/planning, the only question being whether llama-cpp is being built in a way that is compatible with what ollama expects. Have you looked at ollama's build script? Besides a couple patches, ollama also modifies `${llama-cpp}/examples/server/CMakeLists.txt` to include their own`${ollama}/llm/ext_server/CMakeLists.txt`, which adds `${ollama}/llm/ext_server/ext_server.cpp` as a library. And I'm not sure what other customization ollama might have made, since I haven't yet had the time to thoroughly read through ollama's build script.

While this sort of integration is my end goal, I'm not convinced that it'll be simple to get working.
