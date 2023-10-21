From: "hexclover" <hexclover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Sat, 21 Oct 2023 14:21:29 +0000
Message-ID: <262506.rc1367737608@nixpkgs.nixlore.dev>
In-Reply-To: <262506.rc1367718362@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev> <262506.rc1367718362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506#discussion_r1367737608
X-GitHub-Login: hexclover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -27,12 +27,15 @@
> [...]
>  assert (pname != null || version != null) -> (name == null && pname != null); # You must declare either a name or pname + version (preferred).
>  
>  with builtins;
>  let
> -  pname = if args ? name && args.name != null then args.name else args.pname;
> -  versionStr = lib.optionalString (version != null) ("-" + version);
> +  pname = if args ? pname && args.pname != null then args.pname else lib.getName args.name;
> +  versionStr = lib.optionalString (version != null || name != null) ("-" + (if version != null then version else (lib.getVersion name)));

Done, please test using the following:
```nix
test = drv: { "pname" = drv.pname or "<no-pname>"; "name" = drv.name or "<no-name>"; "version" = drv.version or "<no-version>"; }
# These should succeed
test (buildFHSEnvBubblewrap { "pname" = "hello"; "version" = "1.2.3"; }) # { name = "hello-1.2.3"; pname = "hello"; version = "1.2.3"; }
test (buildFHSEnvBubblewrap { "name" = "hello-1.2.3"; }) # { name = "hello-1.2.3"; pname = "hello"; version = "1.2.3"; }
test (buildFHSEnvBubblewrap { "name" = "hello"; }) # { name = "hello"; pname = "hello"; version = null; }
test (buildFHSEnvBubblewrap { "pname" = "hello"; }) # { name = "hello"; pname = "hello"; version = null; }
```
To avoid repeating the test on presence of `args.pname`, I used an attrset to set `pname` and `version` at the same time. Please let me know whether you think that is appropriate.

BTW, I start to doubt whether it's OK for a derivation to have both `name` and `pname`. Note that is https://github.com/NixOS/nixpkgs/commit/055b69b76dc66c24d7b948b2c913eaf438194fbd#diff-61606177a03a1eb20736852c5d456ad6d4da6742367795d1d452a29a6d8605a5 that starts to preserve `pname` in `buildFHSEnvBubblewrap`; before that the result derivation contains only `name`.
