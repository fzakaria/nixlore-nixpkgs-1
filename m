From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck-cli: fix missing `java.logging` module
Date: Sun, 20 Jul 2025 19:19:49 +0000
Message-ID: <423987.c3094719382@nixpkgs.nixlore.dev>
In-Reply-To: <423987@nixpkgs.nixlore.dev>
References: <423987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423987#issuecomment-3094719382
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After playing around with `java --list-modules` I found that the temurin JRE almost has every module that the original JDK has except those that are almost certainly not used during runtime.

I guess you meant `[...] not used during buildtime.` ?

> If you want to avoid any issues with the package, you could just revert back to using the full jdk

That's not the way I usually work. Embedding the JDK for runtime is a waste of resource, see this PR https://github.com/NixOS/nixpkgs/pull/422077 where I switch from the JDK to the JRE and the size of the closures.

Yes, I am aware that I can override it, but I would prefer to do things correctly in `nixpkgs` so that it is available for everybody, and it is using less resources.
