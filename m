From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: fix requires typescript
Date: Mon, 22 Jul 2024 06:29:24 +0000
Message-ID: <329074.c2242186875@nixpkgs.nixlore.dev>
In-Reply-To: <329074@nixpkgs.nixlore.dev>
References: <329074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329074#issuecomment-2242186875
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

many types of projects that contain javascript may not have a package.json at all such as go templ projects. This server always needs typescript to run. It feels like nix should include it rather than making users install it separately via a separate means

I was unable to get this to work by installing stuff in many different ways within neovim itself and/or the neovim wrapper and/or globally without the override mentioned above.

I dont use javascript much but it was throwing an error and aborting in my go project whenever I opened a file containing any javascript and I couldnt figure out why and then I saw the removal, added it back, and it worked. The go project in question has a jsconfig.json and no typescript in it at all. It has a couple .js files and a couple templ files with javascript in them.

It worked well prior to the removal, the removal happened, it no longer worked. Im struggling to see the downside of including it, or the benefits of not including it. The user needs to download it anyway.
