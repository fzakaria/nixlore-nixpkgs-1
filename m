From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fzf: 0.47.0 -> 0.49.0
Date: Wed, 10 Apr 2024 20:04:49 +0000
Message-ID: <298692.c2048348137@nixpkgs.nixlore.dev>
In-Reply-To: <298692@nixpkgs.nixlore.dev>
References: <298692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298692#issuecomment-2048348137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update derivation to not install old auto-completions

The shell scripts are just embedded (https://github.com/junegunn/fzf/blob/master/main.go#L15-L28) using go's inbuilt embed feature.
So we lost options here for nothing and we should probably revert this to easily disable completion or keybindings again.

For completion I don't think there is any way to disable them completely https://github.com/junegunn/fzf/blob/master/shell/completion.bash
