From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: add new hooks
Date: Mon, 27 Jan 2025 08:02:21 +0000
Message-ID: <370869.rc1930108868@nixpkgs.nixlore.dev>
In-Reply-To: <370869.patch.f8110737aeed@nixpkgs.nixlore.dev>
References: <370869@nixpkgs.nixlore.dev> <370869.patch.f8110737aeed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370869#discussion_r1930108868
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1375,6 +1375,26 @@ This hook only runs when compiling for Linux.
>  
>  This sets `SOURCE_DATE_EPOCH` to the modification time of the most recent file.
>  
> +### `add-bin-to-path.sh` {#add-bin-to-path.sh}
> +
> +This setup hook adds the `./bin/` directory to the `PATH` environment variable,

This should probably at least explicitly mention it's adding `$out/bin` and not `$sourceRoot/bin` or whatever. Honestly, this is my big concern with this hook: it's not immediately obvious what exactly it does, and the thing it does comes with a bunch of weird caveats (what if there are multiple outputs? what if the binaries are in sbin? etc).
