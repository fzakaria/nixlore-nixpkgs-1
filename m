From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: clean up jdk and jre confusion
Date: Thu, 18 Jul 2024 02:57:40 +0000
Message-ID: <327915.c2235208043@nixpkgs.nixlore.dev>
In-Reply-To: <327915@nixpkgs.nixlore.dev>
References: <327915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327915#issuecomment-2235208043
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I updated the pull request to use jdk_headless which is responsible for the closure diff on linux.

I think this is important because right now the code suggests that you could use a jre to build a jre. E.g. another user might adapt the code to use another jre like this:

```nix
jdk = temurin-jre-bin-21;
```

But this will fail with `jlink: command not found` because mostly only the jdk contains jlink. That is what I mean by building a custom jre with another jre and this is what I want to clean up with this pr.
