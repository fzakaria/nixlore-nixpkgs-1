From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Sun, 03 Aug 2025 22:01:33 +0000
Message-ID: <421159.c3148726394@nixpkgs.nixlore.dev>
In-Reply-To: <421159@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#issuecomment-3148726394
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking my feedback into account. Now it seems that it fails to run on Darwin.
If you can't or don't want to test/fix it on darwin, you may add:
```nix
badPlatforms = [
  # dyld[31736]: Library not loaded: @loader_path/proton-mail-export.dylib
  #   Referenced from: <79E2D416-C502-37AD-84A0-651E1E0BD8C3> {{storeDir}}/bin/proton-mail-export-cli
  #   Reason: tried: '{{storeDir}}/bin/proton-mail-export.dylib' (no such file), '/usr/local/lib/proton-mail-export.dylib' (no such file), '/usr/lib/proton-mail-export.dylib' (no such file, not in dyld cache)
  lib.systems.inspect.patterns.isDarwin

];
```
to `meta`.
