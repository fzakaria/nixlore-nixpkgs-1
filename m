From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: superfluous use of `pname`
Date: Thu, 04 Jan 2024 13:21:25 +0000
Message-ID: <277994.c1877086873@nixpkgs.nixlore.dev>
In-Reply-To: <277994@nixpkgs.nixlore.dev>
References: <277994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-1877086873
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and I cannot find any of these in https://github.com/NixOS/nixpkgs/pull/278611 after a quick glance.

Because it is just the round I. I can include them later.

> . . . at most differs in prefix or postfix (eg. `llvm` - `llvm-project`, `libfuse` - `fuse`). 

Many thanks to provide even more examples for `pname != repo`.

> So they are _expected_ to be connected.

Not all connections need to be or should be encoded.

> Fortunately (unfortunately?), GitHub repo name and user name are case-insensitive.

Neither Nixpkgs is bound by GitHub nor the world of source forges. Just look at the fetchers we have.

Further, there are many other contexts in which we can't assume the URLs are case-insensitive. 
Indeed we can suppose very few about case sensitiveness of URLs:

>  From [Stack Overflow](https://stackoverflow.com/a/17113291):
> Domain names are case insensitive according to [RFC 4343](https://tools.ietf.org/html/rfc4343). The rest of URL is sent to the server via the GET method. This may be case sensitive or not. 

> 
> 4. More repetition = more error possibilities. We have to write the package name 4 times with `all-packages.nix` (2 in all-packages, 1 for file name, 1 in `pname`), and 2 times with `by-name` (1 for file name, 1 in `pname`). Spliting `repo` and `pname` will bring it back to 3 times.

The examples you provided are not expected to change in a long term. Hardcoding them brings no harm, even for the Mousepad users.
Further, I subscribe the arguments from eclairevoiyant here.

Further, pushing it a bit far, e.g. interpolating every appearance of `pname` in `meta.{changelog,longDescription,homepage, downloadPage}` would be a really bad idea. 

What about Bochs? Should we interpolate it like

```nix
  pname = "bochs";
  repoOwner  = pname + "-emu";
  repoName = 
    let
      splitted = builtins.match "(.)(.*)" pname;
    in
      concatStringsSep "" (singleton (toUpper (head splitted)) ++ (tail splitted));
```

Remembering that the string "Bochs" appears on the `longDescription` and is connected to `pname` -- _so just use it_?
