From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrophe: 0.12.3 -> 0.13.1
Date: Sat, 23 Mar 2024 14:00:40 +0000
Message-ID: <298364.rc1536638062@nixpkgs.nixlore.dev>
In-Reply-To: <298364.patch.8458fcf73afb@nixpkgs.nixlore.dev>
References: <298364@nixpkgs.nixlore.dev> <298364.patch.8458fcf73afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298364#discussion_r1536638062
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libstrophe/package.nix b/pkgs/by-name/li/libstrophe/package.nix
> @@ -6,21 +6,22 @@
> [...]
>      rev = version;
> -    sha256 = "EDgdKJ7wqUoThy0t1r39p2lbn64uvTDoIqNCzhpWnZ8=";
> +    sha256 = "sha256-JMuvWspgXs+1dVWoo6kJVaf6cVvYj8lhyyu4ZILKeOg==";
>    };
>  
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
> -  buildInputs = [ openssl expat libtool check ];
> +  buildInputs = [ openssl expat libtool check zlib ];

Try to build it with

```suggestion

  strictDeps = true;

```

If it fails, set it as false and write a small comment saying what happened.
