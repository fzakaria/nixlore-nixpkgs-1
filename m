From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yalc: migrate from nodePackages
Date: Mon, 04 Nov 2024 04:18:21 +0000
Message-ID: <323301.rc1827174130@nixpkgs.nixlore.dev>
In-Reply-To: <323301.patch.7614e2c62f4a@nixpkgs.nixlore.dev>
References: <323301@nixpkgs.nixlore.dev> <323301.patch.7614e2c62f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323301#discussion_r1827174130
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yalc/package.nix b/pkgs/by-name/ya/yalc/package.nix

##### Package tests

Non-blocking: At least one `passthru.tests` would be appreciated. Something like this, to ensure the package can execute successfully:

```nix
  passthru.tests.yalc-help = runCommand {} ''
    ${lib.getExe finalAttrs.package} help > "$out"
  '';
```

##### Update script

Non-blocking: An update script allows the package to essentially maintain itself by scripting updates.

```nix
  passthru.updateScript = nix-update-script { };
```
