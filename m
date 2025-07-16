From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimix-cursors: cursors are all empty files (or links to empty files)
Date: Wed, 16 Jul 2025 08:04:53 +0000
Message-ID: <404459.c3077461273@nixpkgs.nixlore.dev>
In-Reply-To: <404459@nixpkgs.nixlore.dev>
References: <404459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404459#issuecomment-3077461273
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken again on the `nixos-25.05` branch, due to the backport https://github.com/NixOS/nixpkgs/commit/80f686a32b35c68bc1d2e264ab64a377a5f70b01 of PR https://github.com/NixOS/nixpkgs/pull/413546 relying on PR https://github.com/NixOS/nixpkgs/pull/410268 (which has not been backported) to function. As is, the build produces empty files again due to the `cairosvg` package from `nixos-25.05` not providing the `cairosvg` binary.

```
$ nix build github:NixOS/nixpkgs/nixos-25.05#vimix-cursors
# -> result/share/icons/Vimix-white-cursors/cursors/default is empty
```

```
$ nix build github:NixOS/nixpkgs/nixos-unstable#vimix-cursors
# -> result/share/icons/Vimix-white-cursors/cursors/default is not empty
```
