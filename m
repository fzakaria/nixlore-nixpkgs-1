From: "requaos" <requaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Wed, 05 Jun 2024 18:34:59 +0000
Message-ID: <296134.c2150707729@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2150707729
X-GitHub-Login: requaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the authentication stuff, it seems like there's at least an opportunity to improve the documentation. You mention `.netrc`. Is that just being used for curl, or does `nix-prefetch-url` understand it?

`fetchurl` uses `curl`, but from within the sandbox curl may not be able to see your netrc file, so this may help to explicitly inject the netrc:

```nix
netrc = builtins.path { name = "netrc"; path = ~/.netrc; };

fetchurlPrivate = opts: nixpkgs.fetchurl (opts // {
  curlOpts = "${opts.curlOpts or ""} --netrc-file ${netrc}";
});

buildDotnetModule = nixpkgs.buildDotnetModule.override {
  mkNugetDeps = nixpkgs.mkNugetDeps.override {
    fetchurl = fetchurlPrivate;
  };
};
```
thx @hanleym for the solution :grin:
