From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Sun, 09 Jun 2024 20:52:34 +0000
Message-ID: <318511.c2156784777@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2156784777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Until proven wrong, I do not think any of the bug related to mishandling of unicode has been a showstopper.

The linked above dotnet cli is a real show stopper and until the library update is propagated to all tools, you cannot use it and the update scripts are not working. For my understanding, that is a show stopper.

You can reproduce that with:
- nix-build -A ArchiSteamFarm.fetch-deps
- ./result

That will fail with ``error NU1301: Unable to load the service index for source https://api.nuget.org/v3/index.json`` regardless if ``AZURE_TELEMETRY_DISABLED=1`` is set or not.
