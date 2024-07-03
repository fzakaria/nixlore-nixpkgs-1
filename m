From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: fix Darwin builds
Date: Wed, 03 Jul 2024 03:56:29 +0000
Message-ID: <324137.c2205039322@nixpkgs.nixlore.dev>
In-Reply-To: <324137@nixpkgs.nixlore.dev>
References: <324137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324137#issuecomment-2205039322
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course, you are right, @paparodeo 🤦 Apologies it's getting late for me in the day and I probably should get some 😴💤

no worries. in general it should work but doesn't for this package due to the way they setup their autoconfig stuff;  so passing `CXXFLAGS` into configure as an argument or an environment variable doesn't work, and neither does passing CXXFLAGS to make as an argument due to the fact that it is already set in the Makefile and thus will get clobbered. usually, either of the options are available to packages that use autoconfig tools but this one is an exception.
