From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csharp-ls: add darwin platforms
Date: Mon, 15 Jan 2024 12:55:33 +0000
Message-ID: <281005.c1892127023@nixpkgs.nixlore.dev>
In-Reply-To: <281005@nixpkgs.nixlore.dev>
References: <281005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281005#issuecomment-1892127023
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is possible to omit `meta.platforms` and there are lots of examples of this inside nixpkgs.

And, if I am reading the linked docs correctly, I believe the consequence of omitting `meta.platforms` is that hydra doesn't cache builds for that package.  So it is optional and there is no default.

For example, in the terraform package, there is no `meta.platforms`. I know from personal experience that every time the terraform version is updated, I have to build it locally.
https://github.com/NixOS/nixpkgs/blob/a382cd09c265d1951c3ea6c7a1de61d8318b1353/pkgs/applications/networking/cluster/terraform/default.nix#L51-L70
