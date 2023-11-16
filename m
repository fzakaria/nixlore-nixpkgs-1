From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist-electron: 8.9.3 -> 8.10.1
Date: Thu, 16 Nov 2023 02:12:27 +0000
Message-ID: <267602.c1813672922@nixpkgs.nixlore.dev>
In-Reply-To: <267602@nixpkgs.nixlore.dev>
References: <267602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267602#issuecomment-1813672922
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





> I get a build failure:
> 
> ```
> error: builder for '/nix/store/vk5lrg3yizbvgpx19bfn0w07rhkakixj-todoist-electron.drv' failed with exit code 1;
>        last 2 log lines:
>        > mv: missing destination file operand after '/nix/store/qlrag7vpjadv6b1lkgb32dm95km3bzdj-todoist-electron/bin/todoist-electron'
>        > Try 'mv --help' for more information.
>        For full logs, run 'nix log /nix/store/vk5lrg3yizbvgpx19bfn0w07rhkakixj-todoist-electron.drv'.
> error: 1 dependencies of derivation '/nix/store/gw15951bhwg9l2cj88sv959bnqzhmdww-review-shell.drv' failed to build
> ```
> 
> but the pname thing does appear to be fixed, thanks :)
> 
> I found #262506 in the meantime which seems like it might fix the underlying problem.

Fixed in latest push :)
By the way, I think the root cause is ```wrapAppImage```: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix#L41-L47, which will define `name` as `pname-version`.
