From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Thu, 21 Nov 2024 21:40:02 +0000
Message-ID: <309327.c2492392909@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#issuecomment-2492392909
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to update `./deps.nix`. Currently there is error in configure phase:

```
Running phase: configurePhase
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/sharp/Olympus.Sharp.csproj : error NU1102: Unable to find package Microsoft.NETFramework.ReferenceAssemblies with version (>= 1.0.3) [/build/source/sharp/Olympus.Sharp.sln]
/build/source/sharp/Olympus.Sharp.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 1.0.2 ] [/build/source/sharp/Olympus.Sharp.sln]
  Failed to restore /build/source/sharp/Olympus.Sharp.csproj (in 157 ms).
```
