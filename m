From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update on 2024-10-20
Date: Sun, 20 Oct 2024 17:32:47 +0000
Message-ID: <349875.rc1807902377@nixpkgs.nixlore.dev>
In-Reply-To: <349875.patch.f24628099dcf@nixpkgs.nixlore.dev>
References: <349875@nixpkgs.nixlore.dev> <349875.patch.f24628099dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349875#discussion_r1807902377
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/patches/ranger.nvim/fix-paths.patch b/pkgs/applications/editors/vim/plugins/patches/ranger.nvim/fix-paths.patch
> @@ -1,17 +1,26 @@
> [...]
> + 		vim.api.nvim_buf_delete(1, { force = true })
> + 		return string.format(
> +-			"ranger  --choosefiles=%s %s %s",
> ++			"@ranger@  --choosefiles=%s %s %s",
> + 			SELECTED_FILEPATH,
> + 			create_ranger_cmd_flags(create_cmd_values(opts.keybinds)),
> + 			get_absolute_argument()
> +@@ -209,7 +209,7 @@ end

Is this a version bump fix ? Or has it always needed this? Might be nice to be a separate commit and add a note about reason for it.
