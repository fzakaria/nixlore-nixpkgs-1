From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's not possible to add native dependencies into Jetbrains IDEs' environments
Date: Mon, 24 Jun 2024 18:33:13 +0000
Message-ID: <279183.c2187171744@nixpkgs.nixlore.dev>
In-Reply-To: <279183@nixpkgs.nixlore.dev>
References: <279183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279183#issuecomment-2187171744
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have somewhat of the same problem with Rider + Dotnet + some native libraries, specially MediaInfo. A found a trick with using `symlinkJoin` and `wrapProgram`/`makeWrapper` to start Rider with a special LD_LIBRARY_PATH. https://github.com/zlepper/nixos-config/blob/master/software/development/dotnet.nix 

It's not very elegant, but it works fine for my usecase at least, not sure if it can help you?
