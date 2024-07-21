From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Sun, 21 Jul 2024 19:50:12 +0000
Message-ID: <326272.rc1685802122@nixpkgs.nixlore.dev>
In-Reply-To: <326272.rc1685775533@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.rc1685775533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1685802122
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/wrapper-lib.c b/pkgs/by-name/li/libfprint-2-tod1-broadcom/wrapper-lib.c
> @@ -0,0 +1,23 @@
> [...]
> +    size_t from_len = strlen(from);
> +    if (fn_len > from_len && memcmp(fn, from, from_len) == 0) {
> +        size_t to_len = strlen(to);
> +        char* rewritten = calloc(fn_len + (to_len - from_len) + 1, 1);
> +        memcpy(rewritten, to, to_len);
> +        memcpy(rewritten + to_len, fn + from_len, fn_len - from_len);
> +
> +		printf("fopen_wrapper.c: Replacing path '%s' with '%s'\n", fn, rewritten);

fixed
