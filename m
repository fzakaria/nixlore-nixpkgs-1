From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Thu, 24 Apr 2025 23:24:00 +0000
Message-ID: <397316.rc2059368645@nixpkgs.nixlore.dev>
In-Reply-To: <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2059368645
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,6 +7,23 @@
> [...]
>    cfg = config.services.postsrsd;
> +  runtimeDirectoryName = "postsrsd";
> +  runtimeDirectory = "/run/${runtimeDirectoryName}";
> +  # TODO: follow RFC 42, but we need a libconfuse format first:
> +  #       https://github.com/NixOS/nixpkgs/issues/401565
> +  # Arrays in `libconfuse` look like this: {"Life", "Universe", "Everything"}
> +  # See https://www.nongnu.org/confuse/tutorial-html/ar01s03.html
> +  libconfuseDomains = "{ " + lib.concatStringsSep ", " (map (x: ''"${x}"'') cfg.domains) + " }";

Would it make sense to use something like `toJSON` to serialise the string values? This would handle chars that need escaping (e.g. serialising `"` as `\"`).

```suggestion
  libconfuseDomains = "{ " + lib.concatStringsSep ", " (map builtins.toJSON) cfg.domains) + " }";
```

Also: you can use [`lib.concatMapStringsSep`](https://noogle.dev/f/lib/concatMapStringsSep) to combine `map` and `concatStringsSep` into a single call:

```suggestion
  libconfuseDomains = "{ " + lib.concatMapStringsSep ", " builtins.toJSON cfg.domains + " }";
```
