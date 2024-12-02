From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.tiny-devicons-auto-colors-nvim: init at 2024-08-23
Date: Mon, 02 Dec 2024 00:41:37 +0000
Message-ID: <360919.c2510342681@nixpkgs.nixlore.dev>
In-Reply-To: <360919@nixpkgs.nixlore.dev>
References: <360919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360919#issuecomment-2510342681
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It dependents on `nvim-web-devicons` https://github.com/rachartier/tiny-devicons-auto-colors.nvim/blob/a39fa4c92268832f6034306793b8acbfec2a7549/lua/tiny-devicons-auto-colors/config.lua#L125

We're not bundling that dependency anymore in vimPlugins. That's going to be a nativeCheckInput in https://github.com/NixOS/nixpkgs/pull/352277. But, since it's a pcall in an apply function it doesn't even matter there. Context: https://github.com/NixOS/nixpkgs/pull/358809 and https://github.com/NixOS/nixpkgs/pull/359307#discussion_r1858701487, pulling in certain dependencies that can be mocked by other plugins can cause issues for users so in matrix we talked about not including these automatically.
