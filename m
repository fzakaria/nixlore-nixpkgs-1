From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mamba-cpp: init at 2.0.5
Date: Sun, 16 Feb 2025 16:14:25 +0000
Message-ID: <352030.c2661504630@nixpkgs.nixlore.dev>
In-Reply-To: <352030@nixpkgs.nixlore.dev>
References: <352030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352030#issuecomment-2661504630
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, maintainer of the related `micromamba` package here.
This pretty much makes it unnecessary to package micromamba 2 per se :+1: 

Ideally I think this should be a wrapper over the `libmamba` package.
One issue I've seen packaging this, also present here:

```
$ nix run github:nixos/nixpkgs/b53b83ac9a982a5b45c339a70dd9c97c5aae96dc#mamba-cpp
info     libmamba ****************** Backtrace Start ******************
debug    libmamba Loading configuration
trace    libmamba Compute configurable 'create_base'
trace    libmamba Compute configurable 'no_env'
trace    libmamba Compute configurable 'no_rc'
trace    libmamba Compute configurable 'rc_files'
trace    libmamba Compute configurable 'root_prefix'
critical libmamba `mamba` binary not found.
    Please set `MAMBA_ROOT_PREFIX`.
info     libmamba ****************** Backtrace End ********************
```

but this works within a `nix shell` :man_shrugging:
