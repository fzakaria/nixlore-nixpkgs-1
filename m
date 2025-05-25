From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enroot: init at 3.5.0
Date: Sun, 25 May 2025 14:24:30 +0000
Message-ID: <410375.c2907856169@nixpkgs.nixlore.dev>
In-Reply-To: <410375@nixpkgs.nixlore.dev>
References: <410375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410375#issuecomment-2907856169
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please double check executable dependencies.
> 
> ```
> => ./results/enroot-x86_64-linux/bin/enroot
> ./results/enroot-x86_64-linux/bin/enroot: line 64: compgen: command not found
> Usage: enroot COMMAND [ARG...]
> 
> Command line utility for manipulating container sandboxes.
> 
>  Commands:
>    batch  [options] [--] CONFIG [COMMAND] [ARG...]
>    bundle [options] [--] IMAGE
>    create [options] [--] IMAGE
>    exec   [options] [--] PID COMMAND [ARG...]
>    export [options] [--] NAME
>    import [options] [--] URI
>    list   [options]
>    remove [options] [--] NAME...
>    start  [options] [--] NAME|IMAGE [COMMAND] [ARG...]
>    version
> ```

compgen is a builtin

this is maybe complaining because the hashbang is not pointing to a bashInteractive
