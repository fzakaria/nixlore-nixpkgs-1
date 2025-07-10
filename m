From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {rundeck, rundeck-cli}: switch to jre
Date: Thu, 10 Jul 2025 14:02:54 +0000
Message-ID: <424017.c3057597895@nixpkgs.nixlore.dev>
In-Reply-To: <424017@nixpkgs.nixlore.dev>
References: <424017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424017#issuecomment-3057597895
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that's perfectly true, following the closure of my PR.
> JRE was rejected.

I guess you're referring to https://github.com/NixOS/nixpkgs/pull/422184 ? Please indicate it next time so that people coming here are aware of the context.

> But I also heard your need to reduce the package size.

No, I'm looking at including the minimum required dependencies to make it work correctly, I don't really care about the size. Since the documentation of `rundeck-cli` does not mention anything about the Java module it requires, I initially used `jre11_minimal`, but apparently it was not enough so I created https://github.com/NixOS/nixpkgs/pull/423987. `rundeck-cli` developers are assuming we are all using a JRE with some already enabled modules, but it is not the case in Nix. Things needs to be explicitly defined.

> And I should also point out that Temurin doesn't add modules.

Then perhaps we should agree on what is a `module` ? As I said just before, without adding `java.logging` in `jre11_minimal`, `rundeck-cli` does not work. How come it works without any module in Temurin? Please clarify.
