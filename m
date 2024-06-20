From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: clean up wrapper, add options and format
Date: Thu, 20 Jun 2024 15:26:27 +0000
Message-ID: <321076.c2180977799@nixpkgs.nixlore.dev>
In-Reply-To: <321076@nixpkgs.nixlore.dev>
References: <321076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321076#issuecomment-2180977799
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find @linsui 's suggestion simpler and more tractable from an implementation point of view. Having all those `withX` is a recipe for errors. Having a simple list makes for clearer code, easier overrriding and so on.

On the question of adding exif by default, I dont really mind but the more you add, the harder it becomes to maintain (you get tickets because the dependency failed while it is not very impactful) and the closure increases. I would like to use yazi on servers as well where exif files is not required but space is limited so I would favor not including it
