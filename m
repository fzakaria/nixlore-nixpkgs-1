From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Mon, 26 Aug 2024 12:04:23 +0000
Message-ID: <263295.c2310043421@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#issuecomment-2310043421
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The scenario to care about is those who didn't put rsync into their configs because it was already included in the base system

If we really care a lot, then this change can be locked behind a state version, because changing it means you give consent to breaking changes.

And if we don't want to bloat NixOS code with state version checks that keep legacy code, then this change can be just another major release breaking change, people that upgrade from one major NixOS version to another also give their consent to breaking changes and should read release notes.

Although having perl of all things installed by default is not something that needs to be removed ASAP or else the user experience is ruined, I still don't want to see it be installed by default in 5 years despite it not being a dependency.
