From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tailscale
Date: Thu, 13 Mar 2025 16:36:31 +0000
Message-ID: <387340.c2721923297@nixpkgs.nixlore.dev>
In-Reply-To: <387340@nixpkgs.nixlore.dev>
References: <387340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387340#issuecomment-2721923297
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or for folks that don't have the `gh` tool install a simple `curl` call works fine, and I don't think the double `xargs` is necessary:

```console
$ nix eval --json nixpkgs#tailscale.meta.maintainers |
    jq -r '.[].githubId' |
    xargs -I{} curl --silent https://api.github.com/user/{} |
    jq -r .login
```

And it looks like this is *probably* fine most of the time, although technically someone could change their handle and forget to update that line in maintainers:

```console
$ nix eval --json nixpkgs#tailscale.meta.maintainers |
    jq -r '.[].github'
```
