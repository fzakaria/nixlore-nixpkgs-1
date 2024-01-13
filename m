From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: change etags for statically compressed files served from store
Date: Sat, 13 Jan 2024 20:20:38 +0000
Message-ID: <278380.rc1451599353@nixpkgs.nixlore.dev>
In-Reply-To: <278380.rc1450802529@nixpkgs.nixlore.dev>
References: <278380@nixpkgs.nixlore.dev> <278380.rc1450802529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278380#discussion_r1451599353
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/nix-etag-1.15.4.patch b/pkgs/servers/http/nginx/nix-etag-1.15.4.patch
> @@ -46,19 +45,21 @@ index cb49ef74..7b456993 100644
> [...]
>  +        if (etag->value.data == NULL) {
>  +            ngx_free(real);
>  +            etag->hash = 0;
>  +            return NGX_ERROR;
>  +        }
>  +
> -+        ngx_memcpy(etag->value.data, ptr1, etag->value.len);
> ++        etag->value.len = ngx_sprintf(etag->value.data, "\"\%s-%xO\"",

`value.len` is set to the length of the resulting string, and `value.data` is set to the string itself. We're allocating from the request's memory pool (which gets freed after the request is handled), and writing into that allocated memory. The `content-length` part of the string can vary in length, which is why we don't know `value.len` ahead of time.

This is the same logic that the [upstream does](https://github.com/nginx/nginx/blob/b8fb83b8d2e7ca03d43176b767f1fc657f1c1ee2/src/http/ngx_http_core_module.c#L1695-L1704) for Etags, and what the patched Nginx does for paths outside of Nix store.
