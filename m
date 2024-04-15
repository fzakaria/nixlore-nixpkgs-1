From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obsidian
Date: Mon, 15 Apr 2024 20:03:46 +0000
Message-ID: <304305.c2057708763@nixpkgs.nixlore.dev>
In-Reply-To: <304305@nixpkgs.nixlore.dev>
References: <304305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304305#issuecomment-2057708763
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because you're on the `nixos-23.11` branch, you're using an older version of obsidian that still uses `electron_25`.

You can use the `obsidian` package from the `nixpkgs-unstable` branch, which is the latest version and uses a newer electron.

Or you can do as the error message says and add
```
permittedInsecurePackages = [
  "electron-25.9.0"
];
```
to your config.
