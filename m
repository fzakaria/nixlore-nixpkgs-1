From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: change etags for statically compressed files served from store
Date: Fri, 12 Jan 2024 18:38:22 +0000
Message-ID: <278380.rc1450802529@nixpkgs.nixlore.dev>
In-Reply-To: <278380.patch.f124c7368678@nixpkgs.nixlore.dev>
References: <278380@nixpkgs.nixlore.dev> <278380.patch.f124c7368678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278380#discussion_r1450802529
X-GitHub-Login: RaitoBezarius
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

I don't understand this line, this is supposed to compute an integer, right? Why are we doing string manipulations?

I think, in general, it's good if this patch contains excellent comments on what is happening, I do not want to ship NGINX with potentially memory unsafe patches.
