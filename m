From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Tue, 04 Jun 2024 08:11:49 +0000
Message-ID: <270372.c2146886598@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2146886598
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has highlighted another issue:

> /nix/store/8y83na7h81fw5kr1msmjc7rvx329djp0-dotnet-sdk-8.0.300/sdk/8.0.300/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Publish.targets(351,5): error MSB3021: Unable to copy file "/build/source/src/ArchiveManagement/NexusMods.FileExtractor/runtimes/linux-x64/native/7zz" to "/nix/store/4f0xxir8gd0lihxf2gv8lcphjjh6y12i-nexus-mods-app-0.4.1/lib/nexus-mods-app/runtimes/linux-x64/native//7zz". Access to the path '/nix/store/4f0xxir8gd0lihxf2gv8lcphjjh6y12i-nexus-mods-app-0.4.1/lib/nexus-mods-app/runtimes/linux-x64/native/7zz' is denied. [/build/source/tests/NexusMods.DataModel.Tests/NexusMods.DataModel.Tests.csproj]

Fixing that seems to require https://github.com/Nexus-Mods/NexusMods.App/tree/v0.4.9.3 though (which is blocked by #316293) and it can probably wait until we release.
