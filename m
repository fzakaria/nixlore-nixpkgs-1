From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] libxmlxx: code predates c++17, use -std=c++11; fix darwin
Date: Tue, 28 Nov 2023 02:50:25 +0000
Message-ID: <270249.c1828976469@nixpkgs.nixlore.dev>
In-Reply-To: <270249@nixpkgs.nixlore.dev>
References: <270249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270249#issuecomment-1828976469
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same results for nixpkgs-review as #270090 gobby fails on darwin due to including header file with auto_ptr which is removed by  c++17.
@risicle merged #270090 (thanks!) could you merge the backport? all checks are green!

Result of `nixpkgs-review pr 270249` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- bombono
- cherrytree
- ciftilib
- gobby
- hikounomizu
- libxmlxx
- libxmlxx.devdoc
- lxpanel (lxde.lxpanel)
- mir
- mir.dev
- miriway
- performous
- subtitleeditor
- synfigstudio

<hr>

Result of `nixpkgs-review pr 270249` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- hikounomizu

  1 package failed to build:

- gobby

  3 packages built:

- ciftilib
- libxmlxx
- libxmlxx.devdoc
