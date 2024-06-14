From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: warn and exit if DISPLAY unset
Date: Fri, 14 Jun 2024 14:25:13 +0000
Message-ID: <319435.c2168162196@nixpkgs.nixlore.dev>
In-Reply-To: <319435@nixpkgs.nixlore.dev>
References: <319435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319435#issuecomment-2168162196
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my view even listing all the services to check might be acceptable. In a way I would maybe prefer it. Sure the risk might be that we don't cover everything but covering at least something is better than covering nothing. While printing irrelevant warning in case we apply check to something irrelevant is more harmful then helpful. So in a way being helpful in 80% of cases while not harming anything seems like a good principle to me.


we can even write a simple function that would add this check to the service and then apply this function from the place where [`imports = []` happens](https://github.com/NixOS/nixpkgs/blob/66e35ac7f99041910767022f769f12967520b736/nixos/modules/module-list.nix#L313)?
