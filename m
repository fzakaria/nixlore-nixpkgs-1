From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "electron_25: eol"
Date: Thu, 07 Dec 2023 12:32:16 +0000
Message-ID: <272658.r1770060015@nixpkgs.nixlore.dev>
In-Reply-To: <272658@nixpkgs.nixlore.dev>
References: <272658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272658#pullrequestreview-1770060015
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> This is garbage. We must stop doing this. Just because something is EOL we cannot gate all the people not using it and requiring them to buy very good PCs.

You are entirely ignoring that we did not remove electron-bin 25.x from the tree. The user can simply opt in to using the insecure electron 25 bin package using `nixpkgs.config.permittedInsecurePackages`, which **the evalution failure message will spit out a snippet for you on how to do that**.

Besides that, it should be a motivation to interact with bitwarden upstream to get their electron dependency updated.

When we added electron built from source, it was already controversial if we should add so many expensive hydra jobs, and then we got the green light based on only having the _supported_ (meaning the last 3) versions built in hydra. We can not build 6+ chromium derivations for each staging cycle, especially on aarch64-linux this will kill hydra and even worse backfire into not being able to have Electron built from source at all.
