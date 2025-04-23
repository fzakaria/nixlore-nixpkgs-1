From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Waveforms
Date: Wed, 23 Apr 2025 13:33:33 +0000
Message-ID: <394237.rc2056072413@nixpkgs.nixlore.dev>
In-Reply-To: <394237.patch.ac781c8e6f7e@nixpkgs.nixlore.dev>
References: <394237@nixpkgs.nixlore.dev> <394237.patch.ac781c8e6f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394237#discussion_r2056072413
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waveforms/rewrite-usr.c b/pkgs/by-name/wa/waveforms/rewrite-usr.c
> @@ -0,0 +1,32 @@
> [...]
> +FILE *fopen(const char *restrict pathname, const char *restrict mode) {
> +  FILE *(*fopen_real)(const char *restrict pathname,
> +                      const char *restrict mode) = dlsym(RTLD_NEXT, "fopen");
> +
> +  if (strncmp(pathname, "/usr/", 5) == 0) {
> +    char buf[1024];
> +    strcpy(buf, DRV_DIR);
> +    strcat(buf, pathname + 4);

This is a buffer overflow. Please use safe version.
