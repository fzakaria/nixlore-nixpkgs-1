From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: forgejo: Static File Root Path: "@data@" Is REQUIRED but not accessible.
Date: Thu, 28 Mar 2024 18:34:37 +0000
Message-ID: <299802.c2025867489@nixpkgs.nixlore.dev>
In-Reply-To: <299802@nixpkgs.nixlore.dev>
References: <299802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299802#issuecomment-2025867489
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks a lot for the report!

Turns out, there is a typo in https://github.com/NixOS/nixpkgs/blob/2726f127c15a4cc9810843b96cad73c7eb39e443/pkgs/applications/version-management/forgejo/default.nix#L66

It should be `modules/setting/server.go` not `modules/setting/setting.go`, just like the patch:

https://github.com/NixOS/nixpkgs/blob/2726f127c15a4cc9810843b96cad73c7eb39e443/pkgs/applications/version-management/gitea/static-root-path.patch#L1

This went unnoticed when using forgejo with the nixos module, because we explicitly set `STATIC_ROOT_PATH` in the `app.ini` to `pkgs.forgejo.data` by default[^1].

Will open a PR with a fix shortly :)

[^1]: https://github.com/NixOS/nixpkgs/blob/2726f127c15a4cc9810843b96cad73c7eb39e443/nixos/modules/services/misc/forgejo.nix#L312-L318
