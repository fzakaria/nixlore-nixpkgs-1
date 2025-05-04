From: "tscolari" <tscolari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
Date: Sun, 04 May 2025 15:58:21 +0000
Message-ID: <400458.rc2072651793@nixpkgs.nixlore.dev>
In-Reply-To: <400458.rc2072649838@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev> <400458.rc2072649838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458#discussion_r2072651793
X-GitHub-Login: tscolari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -364,7 +364,7 @@ let
>              homepage
>              mainProgram
>              license
> -            maintainers

I'm honestly not sure. 
I've some packages from 24.11 and some from unstable - if that's what you mean.
e.g.
```
      pkgs.unstable.neovim
      pkgs.tmux
```

fetching the new unstable input caused this error:

```

       error: attribute 'maintainers' missing
       at /nix/store/f2rpl7fcvv9r0rbbdhwcisr98s5925a5-source/pkgs/applications/editors/neovim/wrapper.nix:332:13:
          331|             license
          332|             maintainers
             |             ^
          333|             platforms
```
