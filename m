From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tshock: 5.2.3 -> 5.2.4
Date: Sat, 14 Jun 2025 17:32:47 +0000
Message-ID: <416460.c2972898736@nixpkgs.nixlore.dev>
In-Reply-To: <416460@nixpkgs.nixlore.dev>
References: <416460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416460#issuecomment-2972898736
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely because the .NET version this requires is EOL and marked insecure:
```
       error: Package ‘dotnet-sdk-6.0.428’ in /home/puna/Development/nixpkgs/pkgs/development/compilers/dotnet/build-dotnet.nix:222 is marked as insecure, refusing to evaluate.


       Known issues:
        - Dotnet SDK 6.0.428 is EOL, please use 8.0 (LTS) or 9.0 (Current)
```

Even when explicitly requesting it to be built via `-p tshock`, it refuses:
```
--------- Report for 'x86_64-linux' ---------
1 package marked as broken and skipped:
tshock
```

So you need to set `NIXPKGS_ALLOW_INSECURE=1` before you run `nixpkgs-review`.
