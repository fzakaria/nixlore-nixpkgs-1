From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: patch for libxml2.12
Date: Thu, 01 Feb 2024 16:48:52 +0000
Message-ID: <283175.rc1474780179@nixpkgs.nixlore.dev>
In-Reply-To: <283175.rc1474136674@nixpkgs.nixlore.dev>
References: <283175@nixpkgs.nixlore.dev> <283175.rc1474136674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283175#discussion_r1474780179
X-GitHub-Login: jtojnar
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

Unlike `libxml` extension, we build soap separately from `php.unwrapped`. You can see in https://logs.ofborg.org/?key=nixos/nixpkgs.283175&attempt_id=f8dd8424-de95-4d97-b2d2-2c752497310b that this patch is not applied when building `soap`.

However, it looks like it just fixes (what is for now) a warning so it is not currently strictly necessary. We should either apply it to soap extension too, or drop the soap part.
