From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/labels: init from workflows/labels
Date: Tue, 08 Jul 2025 15:05:12 +0000
Message-ID: <423304.rc2192775565@nixpkgs.nixlore.dev>
In-Reply-To: <423304.rc2192335617@nixpkgs.nixlore.dev>
References: <423304@nixpkgs.nixlore.dev> <423304.rc2192335617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423304#discussion_r2192775565
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/labels/labels.cjs b/ci/labels/labels.cjs
> @@ -0,0 +1,461 @@
> [...]
> +      const next = ((allItems.headers.link ?? '').match(
> +        /<([^<>]+)>;\s*rel="next"/,
> +      ) ?? [])[1]
> +      if (next) {
> +        cursor = new URL(next).searchParams.get('after')
> +        const uploadPath = path.resolve('cursor')
> +        await writeFile(uploadPath, cursor, 'utf-8')
> +        if (!dry) {

Yes, I think so - logging dry actions in general seems sensible for debugging.
