From: "ezemtsov" <ezemtsov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow overriding duplicates in DLL dependencies at dotnet-sdk-setup-hook.sh
Date: Tue, 14 Jan 2025 10:53:03 +0000
Message-ID: <373492.c2589599967@nixpkgs.nixlore.dev>
In-Reply-To: <373492@nixpkgs.nixlore.dev>
References: <373492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373492#issuecomment-2589599967
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied a workaround by filtering out specific packages from the lock file manually. I'm fine to close this PR if upstream doesn't want to change.

```nix
    # Linux runtime DLL comes from both the SDK and the lock file.
    # Filtering it out manually here so that we don't get duplicates
    # on nugetSource construction.
    nugetDeps = lib.pipe ./lock.json [
      lib.importJSON
      (builtins.filter (p: ! lib.strings.hasInfix "App.Runtime.linux-x64" p.pname))
      (map fetchNupkg)
    ];
```
