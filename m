From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Tue, 12 Mar 2024 20:10:43 +0000
Message-ID: <292993.rc1522054580@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1518384201@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1518384201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1522054580
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -0,0 +1,320 @@
> [...]
> +    passthru = let
> +      this = self.callPackage generic args;
> +      jitToggle = this.override {
> +        jitSupport = !jitSupport;
> +      };
> +    in
> +    {
> +      psqlSchema = lib.versions.major version;

> > Yes, but I'd suggest to leave jitSupport ? null around for 1 release and raise a warning if it's not null (i.e. true/false). enableJIT should be set to jitSupport in that case, then.
> 
> Did that in the last commit.

Just realized that renaming `jitSupport` to `enableJIT` doesn't make much sense right now. I somehow stopped after reading `enableSytemd` and thought that's the style we are using.

We currently have:
- `enableSystemd`
- `gssSupport`
- `jitSupport`
- `pythonSupport`

So `enableSystemd` is the outlier which should be renamed.

I took a look how other packages do it:

```
% grep -Er ', with[A-Z][a-z]+' pkgs | wc -l
1257
% grep -Er ', [a-z]+Support' pkgs | wc -l
1180
% grep -Er ', enable[A-Z][a-z]+' pkgs | wc -l
1005
```

So no consensus around nixpkgs overall. Related: https://github.com/NixOS/nixpkgs/issues/143860
