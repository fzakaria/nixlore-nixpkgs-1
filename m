From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: 2.2.0-961 -> 3.0.0-1018
Date: Fri, 29 Dec 2023 09:31:13 +0000
Message-ID: <277313.c1871875180@nixpkgs.nixlore.dev>
In-Reply-To: <277313@nixpkgs.nixlore.dev>
References: <277313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277313#issuecomment-1871875180
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, not sure what's wrong but it's connected with dotnet 8. Seems like only x86_64-darwin works with 8. Maybe it's missing some entries in deps.nix and tries to get them from nuget directly? Not sure.

I rolled back the dotnet upgrade so we're again using dotnet 7. Netcoredbg build instructions still refer to dotnet 7 so I think we'll just migrate to 8 once the upstream repo migrates to it.

I've tested and it builds and runs on x86_64-darwin and aarch64-linux now. We'll see what happens in checks.
