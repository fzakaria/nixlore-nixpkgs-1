From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofimoji-wayland: init
Date: Fri, 14 Mar 2025 12:56:45 +0000
Message-ID: <388852.c2724610361@nixpkgs.nixlore.dev>
In-Reply-To: <388852@nixpkgs.nixlore.dev>
References: <388852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388852#issuecomment-2724610361
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I packaged Rofimoji, it only supported `rofi`. So, it made sense at the time to include `rofi` in the package for Rofimoji. Now that Rofimoji supports many selectors, I am in favor of simply removing `rofi` from `propagatedBuildInputs`. That should allow it to use the version of `rofi` installed on your system. If you have `rofi-wayland` installed, it will use `rofi-wayland`.

The downside to this solution is Rofimoji will fail if no selector is installed on the system. However, the only sensible alternative I see, now that Rofimoji supports many selectors, is for our package to support _every_ selector, which would be a maintenance nightmare.

In conclusion, instead of adding a `rofimoji-wayland` package, I suggest removing `rofi` from `propagatedBuildInputs`.

P.S. I am closing this pull-request, but I encourage you to open a new one with the suggested change instead.
