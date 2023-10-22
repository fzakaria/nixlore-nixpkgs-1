From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild with --target-host hangs in github action environment
Date: Sun, 22 Oct 2023 12:00:49 +0000
Message-ID: <262686.c1774075007@nixpkgs.nixlore.dev>
In-Reply-To: <262686@nixpkgs.nixlore.dev>
References: <262686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262686#issuecomment-1774075007
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> warning-path: Unable to locate data directory derived from $HOME: '/var/empty/.local/share/fish'.
> warning-path: The error was 'Operation not permitted'.
> warning-path: Please set $HOME to a directory where you have write access.
> ```

Your configuration seems to be depending on `$HOME` environment being set and needs to be fixed because this is impure. This is one of the things that #258571 changes and it is expected (so no bug here).

See the reasoning here:
- https://github.com/NixOS/nixpkgs/pull/258571#pullrequestreview-1654441450
- https://github.com/NixOS/nixpkgs/pull/258571#issuecomment-1744318118

To workaround for now you can pass `NIXOS_SWITCH_USE_DIRTY_ENV=1` to `nixos-rebuild`, for example:

```
$ NIXOS_SWITCH_USE_DIRTY_ENV=1 sudo --preserve-env=NIXOS_SWITCH_USE_DIRTY_ENV nixos-rebuild switch --install-bootloader
```

~~Sadly this is probably broken for remote installations until this is fixed in https://github.com/NixOS/nixpkgs/pull/262724.~~ Edit: no it is not.

Keep in mind that `NIXOS_SWITCH_USE_DIRTY_ENV` is a temporary workaround until all activation scripts are fixed to not depend on the environment and will be removed in the future.
