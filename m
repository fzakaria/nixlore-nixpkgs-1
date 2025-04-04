From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Fri, 04 Apr 2025 09:27:20 +0000
Message-ID: <395817.c2778068626@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2778068626
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So why do we not want to wrap cosmic-comp with Xwayland, requiring Xwayland to be globally, but we do want to wrap COSMIC apps with the icon paths rather than requiring them to be globally installed? Shouldn't we at least be consistent?

Ideally, we shouldn't override the cosmic-comp package in the module to disable xwayland unconditionally. But I don't know much about wayland to comment with confidence if the PATH pollution has any adverse affects. So I went ahead with the requested review change mainly because my primary intention of adding the module was to test the packages' state. So first priority was to get the module in, understand the problems (like this cache miss) and fix them as they come up.
