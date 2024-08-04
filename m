From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.131.1
Date: Sun, 04 Aug 2024 14:25:54 +0000
Message-ID: <296424.rc1703228654@nixpkgs.nixlore.dev>
In-Reply-To: <296424.patch.e197edf9ed72@nixpkgs.nixlore.dev>
References: <296424@nixpkgs.nixlore.dev> <296424.patch.e197edf9ed72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296424#discussion_r1703228654
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    "fetch"
> +    "foreach"
> +    "geocode"
> +    "polars"
> +    "python"
> +    "self_update"
> +    "to"
> +  ];

What's different about darwin here? Also there is a whole discussion to be had about what features are included by default... reading through https://github.com/jqnatividad/qsv/blob/master/docs/FEATURES.md, I'd take out `polars` and `python` since they seem unnecessary to me (and I don't think Homebrew includes either: https://github.com/Homebrew/homebrew-core/blob/e174bcda8c3343b726646353031622881e229646/Formula/q/qsv.rb#L26), as well as `self_update` (doesn't make sense if installed with Nix right?) from what you have here.
