From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi-unwrapped: 0.4.2 -> 25.2.7
Date: Fri, 07 Feb 2025 13:48:35 +0000
Message-ID: <380069.c2642997498@nixpkgs.nixlore.dev>
In-Reply-To: <380069@nixpkgs.nixlore.dev>
References: <380069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380069#issuecomment-2642997498
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `init.lua` will work, but with a warning. We should update the implementation to not use a deprecated feature.

My bad, I missed the `initLua` optional parameter in `yazi` (absent from `yazi-unwrapped` of course) during the review, and of course testing `yazi` didn't expose the issue (as I'd have to override `initLua` to expose the issue)

Ideally, there would be automated package tests exercising `initLua`/`mainLua`, at which point the warning would have been noticed.
