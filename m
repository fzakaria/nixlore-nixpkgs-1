From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] postgresqlPackages: enable update scripts and update many packages
Date: Tue, 19 Nov 2024 15:44:46 +0000
Message-ID: <356283.rc1848606515@nixpkgs.nixlore.dev>
In-Reply-To: <356283.rc1848532740@nixpkgs.nixlore.dev>
References: <356283@nixpkgs.nixlore.dev> <356283.rc1848532740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356283#discussion_r1848606515
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresqlExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresqlExtension.nix
> @@ -60,70 +60,88 @@
> [...]
> -        # We'll now remove the /nix/store/<postgresql> part:
> -        if [[ -d "$out${postgresql}" ]]; then
> -            cp -alt "$out" "$out${postgresql}"/*
> -            rm -r "$out${postgresql}"
> -        fi
> +      installFlags = [
> +        "DESTDIR=${placeholder "out"}"
> +      ] ++ prevAttrs.installFlags or [ ];

> but now has another indent which makes it very hard to distinguish between indents from the formatter and actual changes.

I think you need to turn of whitespace diff in the GitHub settings for this one. Then it's actually quite ok.

> Is this the same issue as https://github.com/NixOS/nixfmt/issues/228?

I don't think so. What happened here is:

```diff
-  buildPostgresqlExtension = finalAttrs: prevAttrs: {
+  buildPostgresqlExtension =
+    finalAttrs:
+    {
+      enableUpdateScript ? true,
+      ...
+    }@prevAttrs:
+    {
```

So I replaced `prevAttrs` with a `{ ... } @ ..` construct. I think it's reasonable to have that on a new line.. and then we get a huge diff, because we get another indent level.

So I think the whitespace change here is actually OK. Turning off the GitHub whitespace setting should make this very reviewable.
