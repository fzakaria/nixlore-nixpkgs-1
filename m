From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tailscale
Date: Sun, 09 Mar 2025 00:42:58 +0000
Message-ID: <387340.c2708590256@nixpkgs.nixlore.dev>
In-Reply-To: <387340@nixpkgs.nixlore.dev>
References: <387340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387340#issuecomment-2708590256
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need for a local repo.

```
nix eval --json nixpkgs#tailscale.meta.maintainers | jq -r '.[].githubId' | xargs -n1 | xargs -Ixx gh api /user/xx | jq -r .login
```
