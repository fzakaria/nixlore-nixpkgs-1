From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gambit-project: init at 16.1.1
Date: Sun, 10 Mar 2024 14:30:00 +0000
Message-ID: <282756.rc1518867485@nixpkgs.nixlore.dev>
In-Reply-To: <282756.patch.c49cfc7bee7d@nixpkgs.nixlore.dev>
References: <282756@nixpkgs.nixlore.dev> <282756.patch.c49cfc7bee7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282756#discussion_r1518867485
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gambit-project/package.nix b/pkgs/by-name/ga/gambit-project/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "gambit";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-ElPzJDQ1q+i1OyliychSUA9pT6yGSwjn/sKV0JX5wrQ=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  buildInputs = lib.optional withGui wxGTK31;

```suggestion
  nativeBuildInputs = [ 
    autoreconfHook 
  ] ++ lib.optionals withGui [
    wxGTK31
  ];

  buildInputs = lib.optionals withGui [ 
    wxGTK31 
  ];
  
  strictDeps = true;
```

P.S.: is there any specific flag to set in order to build with GUI?
