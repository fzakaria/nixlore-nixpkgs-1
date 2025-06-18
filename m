From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: added support for plugin alias handling
Date: Wed, 18 Jun 2025 19:20:00 +0000
Message-ID: <417247.c2985439828@nixpkgs.nixlore.dev>
In-Reply-To: <417247@nixpkgs.nixlore.dev>
References: <417247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417247#issuecomment-2985439828
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't mind the feature but I have a hard time understanding why you don't just reference the fork directly.

For some cases this will work (when caddy or xcaddy don't directly import the added plugin) but for the other it won't

If upstream (caddy or xcaddy) directly imports the go module say `github.com/caddy-dns/netcup@v1.0.0`, adding a forked plugins like `github.com/oltdaniel/caddy-dns-netcup@v0.0.0-20250609190907-1de4cf24d747` directly will cause a name collision

So with the aliasing, the xcaddy generated go.mod will translate Nix plugin string `github.com/caddy-dns/netcup=github.com/oltdaniel/caddy-dns-netcup@v0.0.0-20250609190907-1de4cf24d747` to a [replace directive](https://go.dev/ref/mod#go-mod-file-replace) like `replace github.com/caddy-dns/netcup => github.com/oltdaniel/caddy-dns-netcup v0.0.0-20250609190907-1de4cf24d747`

A more concrete example:

```console
$ nix repl -f .
Nix 2.28.3
Type :? for help.
Loading installable ''...
Added 24971 variables.
nix-repl> :b (pkgs.caddy.withPlugins {
                plugins = [
                  "github.com/mholt/caddy-l4@v0.0.0-20250124234235-87e3e5e2c7f9"
                   "github.com/caddy-dns/netcup=github.com/oltdaniel/caddy-dns-netcup@v0.0.0-20250609190907-1de4cf24d747"
                ];
                hash = "sha256-tpvGC7TL+SOZ90FABgeU5L7W7EgZOUurDofkKTZ/pxA=";
              }).src

This derivation produced the following outputs:
  out -> /nix/store/5d3kypk0nv4dsqzv98dld3199vm5s4yf-caddy-src-with-plugins-268dd52c0acb26a4d63cb9eb5d42dad0-2.10.0
$ cat /nix/store/5d3kypk0nv4dsqzv98dld3199vm5s4yf-caddy-src-with-plugins-268dd52c0acb26a4d63cb9eb5d42dad0-2.10.0/go.mod
module caddy

go 1.24.3

replace github.com/caddy-dns/netcup => github.com/oltdaniel/caddy-dns-netcup v0.0.0-20250609190907-1de4cf24d747

require (
    github.com/caddy-dns/netcup v1.0.0
    github.com/caddyserver/caddy/v2 v2.10.0
    github.com/mholt/caddy-l4 v0.0.0-20250124234235-87e3e5e2c7f9
)

require (
    cel.dev/expr v0.19.1 // indirect
...
```
