From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Mon, 30 Jun 2025 13:05:06 +0000
Message-ID: <419255.c3019079477@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3019079477
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy while talking about internals with deno maintainers on their discord, a flatpak contributor told me, they also did a deno build helper for flatpak recently. I looked at the code and it got me thinking.

At flatpak they have a standardized interface for the whole custom fetcher problem.

I thought it would be cool, if nixpkgs could also have a standardized interface. Surely it won't work in every case, but unifying most of the language build helpers could improve maintainability and at the same time encourage to do it the right way, the way you told me to do it now, to decouple the FODs from any upstream changes.

## Single FOD custom fetcher

A  non-importLock custom fetcher could look something like this:

1. The custom fetcher needs to parse the lock and transform it into our standard interface:
```nix
{
  hash="";
  packages= {
    "<unique package or file name>" = {
        url="<url>";
        path=null; # in step 2., the url is transformed into a unique path within the derivation, maybe by creating a hash of the url
        curlOpts=""; # per package curl opts
        meta={}; # object of arbitrary shape that is passed through
      };
      ...
   };
   curlOpts=""; # global curl opts
   derivation=null; # filled in, in step 2.
}
```
2. That data is given to a nixpkgs lib function which creates a FOD using curl to download the packages from the urls and put them where the `path`s point. All those paths are within `$out`.
3. The custom fetcher then restructures the folder structure as necessary in a new derivation using the FOD from step 2. and the `path`s and the meta data.

## importLock custom fetcher

An importLock interface could look something like this:

1. The build helper needs to parse the lock and transform it into our standard interface.
```nix
{
  packages= {
    "<unique package or file name>" = {
        hash="<hash>";
        url="<url>";
        derivation=null; # filled in, in step 2.
        fetchurlArgs={}; # per package args sent to fetchurl
        meta={}; # object of arbitrary shape that is passed through
      };
    ...
  };
  fetchurlArgs={}; # global args sent to fetchurl
}
```
2. That data is given to a nixpkgs lib function which realizes all those FODs individually using `fetchurl` and fills in the `derivation`s.
3. The custom fetcher then assembles the desired folder structure in a new derivation using all those derivations and the meta data.

Probably there could be some useful helper functions for problems that commonly occur.

What do you think about this?
