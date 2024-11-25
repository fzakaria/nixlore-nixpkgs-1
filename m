From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-{sdk,runtime,aspnetcore}_{6,7}: mark as EOL
Date: Mon, 25 Nov 2024 13:14:56 +0000
Message-ID: <358533.c2497995396@nixpkgs.nixlore.dev>
In-Reply-To: <358533@nixpkgs.nixlore.dev>
References: <358533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358533#issuecomment-2497995396
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra doesn’t build insecure packages except for rare exceptions, so packages using these versions won’t be cached, yes. They’ll have to be migrated to supported releases but given the complexity and large attack surface of .NET and upstream’s stated support policies we shouldn’t hold off on marking these before they can be removed, in line with how we handle EOL Node.js and JDK versions. Backporting the updates of the newer versions to 25.05 would be great, although I don’t know if there have been severe CVEs or not and we only support 25.05 for about another month anyway.
