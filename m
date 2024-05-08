From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frr-exporter: init at 1.2.0
Date: Wed, 08 May 2024 11:18:41 +0000
Message-ID: <309442.rc1593863690@nixpkgs.nixlore.dev>
In-Reply-To: <309442.r2045363183@nixpkgs.nixlore.dev>
References: <309442@nixpkgs.nixlore.dev> <309442.r2045363183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309442#discussion_r1593863690
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frr-exporter/package.nix b/pkgs/by-name/fr/frr-exporter/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = ''
> +      Prometheus exporter for FRR version 3.0+ that collects metrics from the
> +      FRR Unix sockets and exposes them via HTTP, ready for collecting by
> +      Prometheus.
> +    '';

```suggestion
    longDescription = ''
      Prometheus exporter for FRR version 3.0+ that collects metrics from the
      FRR Unix sockets and exposes them via HTTP, ready for collecting by
      Prometheus.
    '';
```

> `meta.description` must:
    Be short, just one sentence.
    Be capitalized.
    Not start with the package name.
    More generally, it should not refer to the package name.
    Not end with a period (or any punctuation for that matter).
    Provide factual information.
    Avoid subjective language.

ref: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

You should only put one sentence in `meta.description` and not end it with a period. You can use `meta.longDescription` instead. You must also set `meta.description` to follow these rules.
