From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voidmap: init at 1.1.5-unstable-2023-09-13
Date: Tue, 02 Apr 2024 18:55:50 +0000
Message-ID: <300804.rc1548416993@nixpkgs.nixlore.dev>
In-Reply-To: <300804.rc1547856316@nixpkgs.nixlore.dev>
References: <300804@nixpkgs.nixlore.dev> <300804.rc1547856316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300804#discussion_r1548416993
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voidmap/package.nix b/pkgs/by-name/vo/voidmap/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "void";
> +    rev = "ab32290632fa9477a7e59b884bdfa69fb4b91906";
> +    hash = "sha256-+P83psu+BYzgC/I/Ul7vrbZ99KIybd410/ycsIY1pGI=";
> +  };
> +
> +  cargoHash = "sha256-3pObVbtvT6rL7JZ3DyTWenVog5WdZno1BcgKt+WelFs=";
> +
> +  doCheck = false;

I moved to skipping the offending test. The test case utilizes file io to clone the console stdout to a file with dup2, so I suspect it is the sandbox expectations that were causing the fail. I haven't packaged a Rust application before so if you believe it's worth the effort to patch the test vs skipping the offending `qc_input_events_dont_crash_void` I'm happy to do so.
