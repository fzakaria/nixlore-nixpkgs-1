From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust build support doesn't use `NIX_LDFLAGS` in link flags
Date: Fri, 27 Dec 2024 18:44:07 +0000
Message-ID: <326944.c2563945779@nixpkgs.nixlore.dev>
In-Reply-To: <326944@nixpkgs.nixlore.dev>
References: <326944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326944#issuecomment-2563945779
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait... I think it's because the rust build links with `--as-needed` by default, this works using `NIX_LDFLAGS`:

```nix
NIX_LDFLAGS = [
  "--push-state,--no-as-needed"
  "-lEGL"
  "-lwayland-client"
  "-lxkbcommon"
  "--pop-state"
];
```

I think this might be the culprit: https://github.com/NixOS/nixpkgs/blob/5048836ab7a6de47e490a6e6259b15822d5f5753/pkgs/development/compilers/rust/rustc.nix#L99-L105

I'm not 100% sure, but I think `--push-state` needs to be one arg, and as a seperate arg the `--as-needed` flag leaks out of the scope it was intended to be used in?
