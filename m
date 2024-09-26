From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: add linux plartform, 0.47.10 -> 0.54.3
Date: Thu, 26 Sep 2024 15:39:50 +0000
Message-ID: <338533.c2377321440@nixpkgs.nixlore.dev>
In-Reply-To: <338533@nixpkgs.nixlore.dev>
References: <338533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338533#issuecomment-2377321440
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The necessary change is probably something like replacing

```nix
  installPhase = ''
    runHook preInstall
    install -Dm755 ${srcName} $out/bin/swiftformat
    runHook postInstall
  '';
```

with

```nix
  installPhase = if stdenv.isDarwin then ''
      install -Dm755 ${srcName} $out/bin/swiftformat
    '' else ''
      install -Dm755 ${srcName}_linux $out/bin/swiftformat
    '';
```

I don’t think it’s necessary to run the `preInstall` and `postInstall` hooks, since you haven’t defined any 🙂
