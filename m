From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: export `class` inside `specialArgs`
Date: Tue, 01 Apr 2025 10:57:15 +0000
Message-ID: <395141.r2732305628@nixpkgs.nixlore.dev>
In-Reply-To: <395141@nixpkgs.nixlore.dev>
References: <395141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395141#pullrequestreview-2732305628
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally approving the idea. Would be more consistent, since modules also have access to `options`
Needs some tests.
Right now thinking at least the following would be nice:
- happy path, ensuring that your example works 
- collision with `class` in specialArgs (specialArgs should have higher precedence afaik)
- collision with setting `_module.class`. Should be an error now, no changes needed.
- conditionally import a submodule that defines options.
