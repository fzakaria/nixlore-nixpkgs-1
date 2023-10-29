From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (dlang-dfmt): (init at version v0.15.0)
Date: Sun, 29 Oct 2023 21:15:50 +0000
Message-ID: <264148.c1784227181@nixpkgs.nixlore.dev>
In-Reply-To: <264148@nixpkgs.nixlore.dev>
References: <264148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264148#issuecomment-1784227181
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it has to do with this line:

```nix
with (import ./mkDub.nix { inherit dcompiler; });
```

There's this function called `callPackage` that we use to import files. Among the other magic things it does (e.g. make it overridable), one very iconic feature is the ability to inspect your function and fill out the arguments using the attributes in `pkgs`.

However, when you do a simple `import` and only provide `dcompiler`, nix complains that you haven't provided the `lib` argument (and neither of the other arguments). If you swap it out with this, it will probably resolve:

```nix
with (callPackage ./mkDub.nix { inherit dcompiler; });
```

- https://nixos.org/guides/nix-pills/callpackage-design-pattern.html
- https://summer.nixos.org/blog/callpackage-a-tool-for-the-lazy/
