From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Fri, 05 Apr 2024 04:41:13 +0000
Message-ID: <293838.c2038913453@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2038913453
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is nothing hindering someone to write code like "throw when host is not x86"

a throw error would be fine, actually.  it would be caught by a tryEval in release-attrpaths-superset

calling abort would not be fine, and would probably cause CI to fail.

the only exceptions i know are calling `abort` within src on an unsupported platform, or in a transient derivation which is not exposed to hydra.

so... don't do that?
