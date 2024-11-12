From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Tue, 12 Nov 2024 12:00:10 +0000
Message-ID: <352277.rc1837982914@nixpkgs.nixlore.dev>
In-Reply-To: <352277.rc1837746018@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.rc1837746018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1837982914
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -156,6 +156,13 @@ in
>      nvimRequireCheck = "advanced_git_search.utils";
>    };
>  
> +  # TODO: optional dependency but required for toggleterm

I'm aware of that but this is an interesting case. This is a vim plugin that had optional lua modules so we might need to add a doCheck skip because there is no main lua module
