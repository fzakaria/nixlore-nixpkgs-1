From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.animations-nvim: update overrides
Date: Thu, 16 May 2024 18:49:04 +0000
Message-ID: <307026.c2115966324@nixpkgs.nixlore.dev>
In-Reply-To: <307026@nixpkgs.nixlore.dev>
References: <307026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307026#issuecomment-2115966324
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmajid2301 To "just make it work" you can use my dofile solution, just cherry-pick (or copy and paste the added code from) [this commit](https://github.com/gepbird/nixpkgs/commit/59a4a89bf2d1712235b6fd4e4f2693f488ba4228) to your update-nvim-animation branch.

As I previously said, this solution works but using `dofile` instead of `require` is bad: calling `require` multiple times on the same file will load it only once, but `dofile` will load it **every time**. This makes startup times worse, especially for window-nvim which I believe loads middleclass 3 times. I will dive deeper into lua in nixpkgs to make it work with `require` soon.
