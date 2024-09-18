From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.leetcode-nvim: init at 2024-06-27
Date: Wed, 18 Sep 2024 09:22:35 +0000
Message-ID: <340378.rc1764702930@nixpkgs.nixlore.dev>
In-Reply-To: <340378.patch.6a37e52f779a@nixpkgs.nixlore.dev>
References: <340378@nixpkgs.nixlore.dev> <340378.patch.6a37e52f779a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340378#discussion_r1764702930
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2198,6 +2198,10 @@
>      dependencies = with self; [ plenary-nvim ];
>    };
>  
> +  leetcode-nvim = super.leetcode-nvim.overrideAttrs {
> +    dependencies = with self; [ nui-nvim telescope-nvim ];

Could you add
```
doInstallCheck = true;
nvimRequireCheck = "leetcode";
```
please ?
