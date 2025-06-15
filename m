From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/buildDotnetModule -- cannot get package to build
Date: Sun, 15 Jun 2025 18:35:41 +0000
Message-ID: <417016.c2974535046@nixpkgs.nixlore.dev>
In-Reply-To: <417016@nixpkgs.nixlore.dev>
References: <417016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417016#issuecomment-2974535046
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gastove the first problem is that `projectFile` should be a string path to the project file in the build environment.  That's why it's trying to write to /nix/store.

However, if you fix that, `fetch-deps` still won't work in a flake where `nugetDeps` is in the store, so you need to manually specify the output path, like:

```
$(nix build --no-link --print-out-paths path:#go-north-server.fetch-deps) deps.json
```
