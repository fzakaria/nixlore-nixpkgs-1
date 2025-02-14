From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-test: Add PLAYWRIGHT_BROWSERS_PATH to build environment
Date: Fri, 14 Feb 2025 07:46:39 +0000
Message-ID: <368391.c2658508757@nixpkgs.nixlore.dev>
In-Reply-To: <368391@nixpkgs.nixlore.dev>
References: <368391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368391#issuecomment-2658508757
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things like e.g. urlwatch have playwright as an optional dependency, where the code path isn't hit unless you use a specific configuration (which also specifies the browser to use). With this change, the default config will pull in an entire Chromium, even if it's entirely unused.
