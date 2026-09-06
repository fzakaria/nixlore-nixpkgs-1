From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sun, 06 Sep 2026 03:15:24 +0000
Message-ID: <560397.rc3942806731@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r3942806731
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260906031524._BU7EMO-S-2pGsFurr-mR94I2qiMcmGZ8W8Lc1KCFZo@z>

> diff --git a/nixos/tests/suwayomi-server.nix b/nixos/tests/suwayomi-server.nix
> @@ -33,25 +39,29 @@ in
> [...]
>          };
> +      };
>  
>        testScript = ''
>          machine.wait_for_unit("suwayomi-server.service")
>          machine.wait_for_open_port(1234)
> -        machine.succeed("curl --fail -u alice:pass http://localhost:1234/")
> +        machine.wait_until_succeeds("curl --fail -u alice:pass http://127.0.0.1:1234/", 15)

See https://github.com/NixOS/nixpkgs/pull/560397/changes#r3942806060
