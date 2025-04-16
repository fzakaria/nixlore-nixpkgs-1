From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usque: init at 1.4.1
Date: Wed, 16 Apr 2025 05:39:20 +0000
Message-ID: <399064.r2770826295@nixpkgs.nixlore.dev>
In-Reply-To: <399064@nixpkgs.nixlore.dev>
References: <399064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399064#pullrequestreview-2770826295
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`usque` provides shell completions so we can use a trick i learned yesterday!
```
nativeBuildInputs = [ installShellFiles ];
postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
  let
    emulator = stdenv.hostPlatform.emulator buildPackages;
  in
  ''
    installShellCompletion --cmd usque \
    --bash <(${emulator} $out/bin/usque completion bash) \
    --fish <(${emulator} $out/bin/usque completion fish) \
    --zsh <(${emulator} $out/bin/usque completion zsh)
  ''
);

```
