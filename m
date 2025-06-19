From: "Gastove" <Gastove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule seems to break when specifying the projectFile and setting packNupkg=true?
Date: Thu, 19 Jun 2025 16:27:09 +0000
Message-ID: <283430.c2988641212@nixpkgs.nixlore.dev>
In-Reply-To: <283430@nixpkgs.nixlore.dev>
References: <283430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283430#issuecomment-2988641212
X-GitHub-Login: Gastove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately no, I get the same missing DLL error. This _does_ fix it, however:
```
        preInstall = ''
          mv bin/Release/net9.0/linux-x64/{*.dll,*.pdb} bin/Release/net9.0/
        '';
```
