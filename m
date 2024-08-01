From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: remove -E flag
Date: Thu, 01 Aug 2024 21:25:52 +0000
Message-ID: <331289.r2214028458@nixpkgs.nixlore.dev>
In-Reply-To: <331289@nixpkgs.nixlore.dev>
References: <331289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331289#pullrequestreview-2214028458
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A safer fix would be adding https://github.com/LuaLS/lua-language-server/pull/2775 as a patch. Indeed this flag is poorly documented, but apparently it tells 3rd party libraries that environment variables should be ignored. I've seen some packages that work for most people, but not for a few people with different environments and it's not fun to debug. I'm slightly against removing this flag to not cause breakages.

On the other hand removing the flag doesn't cause any issues on my machine, I can't tell you a scenario where it would break.
