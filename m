From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Sat, 03 Aug 2024 13:15:46 +0000
Message-ID: <292324.rc1702762376@nixpkgs.nixlore.dev>
In-Reply-To: <292324.rc1685503309@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.rc1685503309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1702762376
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/web.nix b/pkgs/build-support/compress-drv/web.nix
> @@ -0,0 +1,111 @@
> [...]
> +    The compressor program that will be executed to get the `COMPRESSOR`
> +    extension. Must have {}, which will be substituted with the file name.
> +
> +    Examples (defaults as of writing):
> +
> +      compressor-gz = "${zopfli}/bin/zopfli --keep {}";
> +      compressor-br = "${brotli}/bin/brotli --keep --no-copy-stat {}";
> +*/

Using doc-comments would be beneficial, since they can be retrieved with :doc in the repl. [since release 2.24](https://discourse.nixos.org/t/nix-2-24-released/49986)
And we plan to render them into the manual. 

`/** */`


Content should be markdown, so its rendered properly

> My knowledge on the documentation infrastructure is a little outdated, so excuse my ignorance, but does this doc-comment appear in one of the manuals?

No not yet.

@motiejus It is planned to migrate all doc comments into one common format:

https://github.com/NixOS/rfcs/blob/c65c8321782b40844167beb48818471f70900d9d/rfcs/0145-doc-strings.md#migration-example

(:doc doesn't work in this particular case, because some features are still missing, but https://noogle.dev should find it after its merged)
