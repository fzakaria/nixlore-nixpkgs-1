From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Sat, 23 Nov 2024 13:40:45 +0000
Message-ID: <349469.c2495483626@nixpkgs.nixlore.dev>
In-Reply-To: <349469@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#issuecomment-2495483626
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated pr with latest playwright version.

> @phaer btw webkit doesn't work on linux in master, I was manage to start it only when I set PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS=1 but after that it fails anyway, probably some dependencies were missed.

@phaer made some progress with this webkit problem, now `PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS=1 playwright test --trace=on --project=webkit` carsh with:
```
    [pid=599960][err] /nix/store/br98y1pf5ynfkqj9gn52a64fkdad1qmc-playwright-webkit/minibrowser-wpe/bin/MiniBrowser: symbol lookup error: /nix/store/rpjlbqnllfg01142cgpa1c4sis2ijqsl-at-spi2-core-2.54.0/lib/libatk-bridge-2.0.so.0: undefined symbol: atk_object_get_help_text
    Call log:
      - <launching> /nix/store/09vyx204ccvdbmsl62ydwxv1fc1z7i1c-playwright-browsers/webkit-2104/pw_run.sh --inspector-pipe --headless --no-startup-window
      - <launched> pid=599960
      - [pid=599960][err] /nix/store/br98y1pf5ynfkqj9gn52a64fkdad1qmc-playwright-webkit/minibrowser-wpe/bin/MiniBrowser: symbol lookup error: /nix/store/rpjlbqnllfg01142cgpa1c4sis2ijqsl-at-spi2-core-2.54.0/lib/libatk-bridge-2.0.so.0: undefined symbol: atk_object_get_help_text
```
