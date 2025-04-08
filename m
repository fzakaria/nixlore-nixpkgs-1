From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Tue, 08 Apr 2025 15:54:56 +0000
Message-ID: <385960.rc2033518868@nixpkgs.nixlore.dev>
In-Reply-To: <385960.r2750516595@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.r2750516595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2033518868
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/arraysAreEqual/tests.nix b/pkgs/build-support/setup-hooks/arrayUtilities/arraysAreEqual/tests.nix
> @@ -0,0 +1,88 @@
> [...]
> +        "dog"
> +      ];
> +    };
> +    expectedBuilderLogEntries = [
> +      "ERROR: genericBuild: arraysAreEqual returned unsuccessfully"
> +    ];
> +  };
> +}

How about testing:

1. `preservesDuplicates'`: fails with `["apple", "bee", "apple"]` and `["apple", "apple", "bee"]`.

2. `whitespace`: fails with `["apple bee" "cat"]` and `["apple" "bee cat"]`.
