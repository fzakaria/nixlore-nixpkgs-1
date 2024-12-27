From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Fri, 27 Dec 2024 20:30:07 +0000
Message-ID: <358586.c2564012300@nixpkgs.nixlore.dev>
In-Reply-To: <358586@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#issuecomment-2564012300
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not work well with a commit-hash version. I'm using https://github.com/mholt/caddy-webdav which does not have a version tag, and it results in an unhelpful build error.

```nix
caddy.withPlugins {
  plugins = [
    "github.com/mholt/caddy-webdav@42168ba04c9dc2cd228ab8c453dbab27654e52e6"
  ];
  hash = "";
}
```

```
caddy> Running phase: installCheckPhase
caddy> Plugins not found: github.com/mholt/caddy-webdav@42168ba04c9dc2cd228ab8c453dbab27654e52e6
```

Thanks to @kusold 's https://github.com/NixOS/nixpkgs/pull/358586#discussion_r1868783011, I need to fill in the magic `v0.0.0-{date}-{shortrev}` to make it build. (Sorry if it's in any obvious format but I'm not a Go dev)

If this is intentional, could we improve the documentation to inform how to generate a valid version string for commit-hash-only plugins? Or if it's possible, could we provide these information directly in build error messages?
