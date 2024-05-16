From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.animations-nvim: update overrides
Date: Thu, 16 May 2024 12:08:40 +0000
Message-ID: <307026.c2115079577@nixpkgs.nixlore.dev>
In-Reply-To: <307026@nixpkgs.nixlore.dev>
References: <307026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307026#issuecomment-2115079577
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added an override in lua packages that replaces middleclass with the fork, but the same error occurred. 

However patching animation-nvim's lua source to include middleclass works. I used `dofile` because that allows sourcing a lua file by full path: https://github.com/gepbird/nixpkgs/commit/59a4a89bf2d1712235b6fd4e4f2693f488ba4228.
But using require would be better, especially for performance, I'm not sure how to do it. Also we need to update windows-nvim similarly, as it directly uses middleclass too.
