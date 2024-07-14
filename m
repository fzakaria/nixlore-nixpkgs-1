From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove .envrc
Date: Sun, 14 Jul 2024 21:49:52 +0000
Message-ID: <325793.c2227492940@nixpkgs.nixlore.dev>
In-Reply-To: <325793@nixpkgs.nixlore.dev>
References: <325793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325793#issuecomment-2227492940
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it’s worth, I think a fairly serious concern that isn’t related to any of these more subjective issues of preference is that if you run `direnv allow` in the Nixpkgs tree and then check out someone’s PR branch in the same directory, they instantly gain arbitrary code execution as your user, bypassing all protections like the build sandbox. The @NixOS/security ping for changes to the relevant files only helps if it’s noticed before someone checks the branch out.

That’s an issue with direnv in general – and I do still use and like it – but Nixpkgs is an especially central target given that it is so popular and that maintainers are constantly dealing with a large number of essentially untrusted pull requests. (You could fairly argue that anyone reviewing Nixpkgs PRs should take greater precautions in general as a result of this, but in practice I suspect almost none do.)
