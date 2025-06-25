From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-lsp: init at 0.1.0
Date: Wed, 25 Jun 2025 21:51:05 +0000
Message-ID: <420044.r2959762318@nixpkgs.nixlore.dev>
In-Reply-To: <420044@nixpkgs.nixlore.dev>
References: <420044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420044#pullrequestreview-2959762318
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try adding
```nix
nativeInstallCheckInputs = [
  versionCheckHook
];
versionCheckProgramArg = "--version";
doInstallCheck = true;
```
before `passthru` please?
