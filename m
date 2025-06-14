From: "rbtmcl" <rbtmcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add opt-in qt6 support
Date: Sat, 14 Jun 2025 19:45:57 +0000
Message-ID: <414613.c2973096214@nixpkgs.nixlore.dev>
In-Reply-To: <414613@nixpkgs.nixlore.dev>
References: <414613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414613#issuecomment-2973096214
X-GitHub-Login: rbtmcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any particular reason why you made this a conditional and opt-in? Instead of having qt enabled and in the closure unconditionally?

In #228751 @Aleksanaa suggested to "provide an option to opt in/out QT dependencies" for (ungoogled-)chromium. I have chosen the opt-in path for the following reasons.

1. People not relying on QT might want to avoid pulling in the qt dependencies at all.
2. This PR only adds QT6 support, not QT support in general. 
3. This change will not break anything accidentally, since there will be no changes if `qt6Support = false`.
4. Building ungoogled-chromium locally is (at least on my machine) expensive and can be avoided with `qt6Support = false`.
