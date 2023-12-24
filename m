From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] addOpenGLRunpath: deprecate
Date: Sun, 24 Dec 2023 20:38:27 +0000
Message-ID: <275241.rc1435877014@nixpkgs.nixlore.dev>
In-Reply-To: <275241.patch.484dd2f92f13@nixpkgs.nixlore.dev>
References: <275241@nixpkgs.nixlore.dev> <275241.patch.484dd2f92f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275241#discussion_r1435877014
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/add-opengl-runpath/default.nix b/pkgs/build-support/add-opengl-runpath/default.nix

This makes Ofborg unhappy. Instead, we can put the warning in `aliases.nix`:

```
# aliases.nix
    addOpenGLRunpath = lib.warn "... deprecated in favour of ..." addRunpathDriver;
```
