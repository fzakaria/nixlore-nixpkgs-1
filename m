From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] treewide/pkgs: remove 'with lib;'
Date: Thu, 15 Aug 2024 17:19:25 +0000
Message-ID: <334470.c2291767714@nixpkgs.nixlore.dev>
In-Reply-To: <334470@nixpkgs.nixlore.dev>
References: <334470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334470#issuecomment-2291767714
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stunkymonkey: I use some variant of this as a cheap-and-cheerful test that _definitely_ doesn't do the same thing as ofBorg but does make sure that everything parses at the top level.

```
watchexec -w pkgs 'fd -tf nix$ pkgs | xargs nix-instantiate --parse > /dev/null'
```

See `watchexec`, `fd`, and `nix-instantiate`. Because stdout is redirected but not stderr, errors still show up.
