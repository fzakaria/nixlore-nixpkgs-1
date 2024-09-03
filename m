From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet - use lib.mkDefault for GTK theme options
Date: Tue, 03 Sep 2024 11:44:11 +0000
Message-ID: <335889.c2326311221@nixpkgs.nixlore.dev>
In-Reply-To: <335889@nixpkgs.nixlore.dev>
References: <335889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335889#issuecomment-2326311221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `(pkgs.formats.toml {}).type` doesn't seem to offer any built in way to document its args.

It is an helper function to turn an attrset into toml. You want to define options in the module system which is a different layer.



> I think it might still be possible with something like:

Yep, this is what I was talking about the whole time.

> Ideally I'd set `programs.regreet.settings.GTK.*` properties only if they have non-default values, but I'm not sure how to do that.

You mean like:

```nix
a = lib.mkOption {
  type = lib.types.str;
  default = "default";
  description = "some description";
};
```

if a is now set, the default is overwritten.
