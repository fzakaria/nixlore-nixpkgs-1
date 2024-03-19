From: "hallettj" <hallettj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Tue, 19 Mar 2024 18:57:12 +0000
Message-ID: <289664.c2007914684@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#issuecomment-2007914684
X-GitHub-Login: hallettj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~How did you generate `yarn.lock`? I'm attempting to update the package for 0.10.24, but it seems I used a different method, and the `yarn.lock` diff is very large. Also I'm not sure my `yarn.lock` works correctly. What I tried was:~~

```sh
nix run nixpkgs#pnpm-lock-export -- --schema yarn.lock@v1
```

**Edit:** Oh I'm sorry - I finally saw the comment:

> To generate the Yarn lockfile, run `yarn install`.

~~Also while I'm here, this package does not run on Wayland without XWayland. (Gitbutler's appimage has the same issue.) There is an error, "(git-butler:2957473): Gtk-WARNING **: 11:53:42.101: cannot open display: ". But from what I've read it seems like Tauri apps should run in Wayland? Anyone happen to know if there is a cargo feature that needs to be enabled, or an env var that needs to be set or something?~~

**Edit:** Updating gitbutler to 0.10.24 fixed the Wayland issue for me.

Thanks for working on the package!
