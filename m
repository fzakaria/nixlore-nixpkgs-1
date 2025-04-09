From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emcee: init at 0.4.5
Date: Wed, 09 Apr 2025 08:35:22 +0000
Message-ID: <395075.r2752582126@nixpkgs.nixlore.dev>
In-Reply-To: <395075@nixpkgs.nixlore.dev>
References: <395075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395075#pullrequestreview-2752582126
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you, this looks good!

I would like to recommend you the following order/layout to enhance readability:
```nix
  vendorHash = "sha256-TU6Z06b+ZkiaK2ArNKIhHMwBludThpSo4RLZO/sirK4=";
  
  ldflags = [
    "-X main.version=${finalAttrs.version}"
  ];

  __darwinAllowLocalNetworking = true;

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

  passthru.updateScript = nix-update-script { };
```

This makes more sense regarding the order in which phases run.

Not a blocker though.

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
