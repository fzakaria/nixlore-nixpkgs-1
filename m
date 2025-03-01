From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp: shell completions unavailable
Date: Sat, 01 Mar 2025 03:25:41 +0000
Message-ID: <385573.c2691896497@nixpkgs.nixlore.dev>
In-Reply-To: <385573@nixpkgs.nixlore.dev>
References: <385573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385573#issuecomment-2691896497
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command raises an error if the Warp daemon is not running yet.
I am not sure if it actually requires the daemon when generating completions. And how to avoid this in packaging phase.

```console
> warp-cli --version
warp-cli 2025.1.861.0
```

```console
> ps -ef | grep -i warp-svc
root      345942       1  0 Feb28 ?        00:00:30 /nix/store/2j0slqr16gf2h4dr1gyazr4zyglpxbj7-cloudflare-warp-2025.1.861/bin/warp-svc
kachick   394815  383847  0 12:20 pts/6    00:00:00 grep -i warp-svc

> warp-cli generate-completions zsh | tail
_warp-cli__vnet_commands() {
    local commands; commands=()
    _describe -t commands 'warp-cli vnet commands' commands "$@"
}

if [ "$funcstack[1]" = "_warp-cli" ]; then
    _warp-cli "$@"
else
    compdef _warp-cli warp-cli
fi
```

```console
> ps -ef | grep -i warp-svc
kachick    12696    2681  0 12:21 pts/2    00:00:00 grep -i warp-svc

> warp-cli generate-completions zsh | tail
Unable to connect to the CloudflareWARP daemon: No such file or directory (os error 2)

Maybe the daemon is not running?
```

ref: [AUR has same request](https://aur.archlinux.org/packages/cloudflare-warp-bin?O=40#comment-974066)
