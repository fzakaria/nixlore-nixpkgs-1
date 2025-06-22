From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_ham: init
Date: Sun, 22 Jun 2025 10:59:07 +0000
Message-ID: <389291.c2994122030@nixpkgs.nixlore.dev>
In-Reply-To: <389291@nixpkgs.nixlore.dev>
References: <389291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389291#issuecomment-2994122030
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So cleaning up after this on unstable is easy. We apply these two config settings to the default kernel and then revert this.  But what do we do for stable?  We don't keep EOL kernels around, but dropping the attribute would be a breaking change.  If this had been set to an LTS kernel, there wouldn't be any big problem, but since it was set to a kernel that's still newer than the latest LTS and now EOL, we have to figure out the least breaking way to keep it around while still following our security practices.

Is the best thing to do just to have it track linux_latest for the rest of 25.05?
