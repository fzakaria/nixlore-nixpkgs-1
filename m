From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Wed, 02 Jul 2025 21:55:36 +0000
Message-ID: <419604.c3029428969@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3029428969
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current draft of bun hooks uses

```nix
              bun install \
                  --force \
                  ${lib.escapeShellArgs (lib.map (package: "--filter=${package}") workspaces)} \
                  ${lib.escapeShellArgs installFlags} \
                  --frozen-lockfile
```

see https://github.com/Eveeifyeve/nixpkgs/blob/53081025fa3fc4a09d35a203ca33ed2898e5c2fa/pkgs/by-name/bu/bun/hooks/default.nix#L55-L59

I'll do some testing if this is more consistent.
