From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptouch-driver: init at 1.7.0
Date: Thu, 15 Feb 2024 18:43:13 +0000
Message-ID: <289111.rc1491459144@nixpkgs.nixlore.dev>
In-Reply-To: <289111.patch.c7639264630e@nixpkgs.nixlore.dev>
References: <289111@nixpkgs.nixlore.dev> <289111.patch.c7639264630e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289111#discussion_r1491459144
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/ptouch-driver/package.nix b/pkgs/by-name/pt/ptouch-driver/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    (fetchpatch {
> +      name = "fix-brother-ql-600.xml";
> +      url = "https://github.com/philpem/printer-driver-ptouch/commit/b3c53b3bc4dd98ed172f2c79405c7c09b3b3836a.patch";
> +      hash = "sha256-y5bHKFeRXx8Wdl1++l4QNGgiY41LY5uzrRdOlaZyF9I=";
> +    })
> +  ];
> +
> +  buildInputs = [ cups cups-filters foomatic-db foomatic-db-engine ghostscript libpng libxml2 ];

```suggestion
  buildInputs = [ cups ghostscript libpng libxml2 patchPpdFilesHook ];
```

`cups-filters` (see the comment on `ppdFileCommands` tho), `foomatic-db` and `foomatic-db-engine` are not needed at runtime, AFAICS? Or is there some non-obvious runtime dependency there?

Also, `patchPpdFilesHook` needs be included here for the hook to be actually executed.
