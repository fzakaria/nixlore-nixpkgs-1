From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onthespot: 0.5 -> 1.0.4
Date: Fri, 22 Nov 2024 03:18:56 +0000
Message-ID: <356878.rc1853231648@nixpkgs.nixlore.dev>
In-Reply-To: <356878.patch.88a215d87c65@nixpkgs.nixlore.dev>
References: <356878@nixpkgs.nixlore.dev> <356878.patch.88a215d87c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356878#discussion_r1853231648
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onthespot/package.nix b/pkgs/by-name/on/onthespot/package.nix
> @@ -4,22 +4,26 @@
> [...]
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-VaJBNsT7uNOGY43GnzhUqDQNiPoFZcc2UaIfOKgkufg=";
> +    hash = "sha256-VuzFsmMqnHfDNuqRXjL3DoZ70XqgRLICv46eh3ySVtA=";
>    };
>  
> +  build-system = [ python3.pkgs.setuptools ];
> +
> +  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";

I'm not sure why this doesn't work. There seems to be an issue with `protobuf` and setting this as a workaround should work.
