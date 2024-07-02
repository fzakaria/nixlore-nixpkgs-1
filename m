From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qmplay2: 24.04.07 -> 24.06.16
Date: Tue, 02 Jul 2024 19:14:19 +0000
Message-ID: <321056.rc1663037641@nixpkgs.nixlore.dev>
In-Reply-To: <321056.patch.fb86fc7d25c7@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev> <321056.patch.fb86fc7d25c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056#discussion_r1663037641
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
> @@ -0,0 +1,21 @@
> [...]
> +        rev = self.version;
> +        fetchSubmodules = true;
> +        hash = "sha256-ECDEyF16GwIKn1raG7J56HFMYk4G6ezwAG2BEy8hUZs=";
> +      };
> +    };
> +  in
> +    self;
> +}

The changes seem reasonable, but I'm having a hard time wrapping my head around the reasoning behind this block. Do you mind if I ask?

How does it help that the code is put into a seperate file if `fetchSubmodules` become discouraged or deprecated in the future?

And what is up with the weirdly recursive let block? Does it somehow make it overridable as a fixpoint expression from `pkgs.qmplay2`?
