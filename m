From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools, thrift: Fix setuptools to give thrift python 3.12 support
Date: Fri, 19 Jul 2024 12:43:04 +0000
Message-ID: <328415.c2239054947@nixpkgs.nixlore.dev>
In-Reply-To: <328415@nixpkgs.nixlore.dev>
References: <328415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328415#issuecomment-2239054947
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot that in https://github.com/NixOS/nixpkgs/pull/326321 we discovered that you can hold `setuptools` in such a way that it tries to do `import distutils`. That makes me prefer this. We shouldn’t break `setuptools` itself and it depends on `import distutils` in some circumstances.

I’d still like to work on getting rid of all these references at some point though…
