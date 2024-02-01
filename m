From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: patch for libxml2.12
Date: Thu, 01 Feb 2024 09:50:34 +0000
Message-ID: <283175.rc1474142075@nixpkgs.nixlore.dev>
In-Reply-To: <283175.rc1474136674@nixpkgs.nixlore.dev>
References: <283175@nixpkgs.nixlore.dev> <283175.rc1474136674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283175#discussion_r1474142075
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/libxml212.patch b/pkgs/development/interpreters/php/libxml212.patch
> @@ -0,0 +1,55 @@
> [...]
> ++	const xmlError *error = xmlGetLastError();
> + 
> + 	if (error) {
> + 		object_init_ex(return_value, libxmlerror_class_entry);
> +diff --git a/ext/soap/php_sdl.c b/ext/soap/php_sdl.c
> +index 651eab23b7..7a7ce304d6 100644
> +--- a/ext/soap/php_sdl.c
> ++++ b/ext/soap/php_sdl.c

If it's applied on PHP, I don't think (_I might be wrong_) it's needed to apply it on the `soap` and `libxml` extensions.
