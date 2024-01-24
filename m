From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Wed, 24 Jan 2024 15:55:30 +0000
Message-ID: <271071.rc1465144143@nixpkgs.nixlore.dev>
In-Reply-To: <271071.patch.eb02e003b067@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.patch.eb02e003b067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1465144143
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -29,20 +26,19 @@
>  , ...
>  } @ args:
>  
> -assert (pname != null || version != null) -> (name == null && pname != null); # You must declare either a name or pname + version (preferred).
> +assert (!args ? pname || !args ? version) -> (args ? name); # You must provide name if pname or version (preferred) is missing.

Nit:

```suggestion
assert (!args ? pname || !args ? version) -> (args ? name); # You must provide name if pname and version (preferred) are missing.
```

It's not an *or*, you must have pname *and* version.
