From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liblldb.so.18.1 shared library dependencies not correctly set
Date: Thu, 30 May 2024 22:59:30 +0000
Message-ID: <315214.c2140977202@nixpkgs.nixlore.dev>
In-Reply-To: <315214@nixpkgs.nixlore.dev>
References: <315214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315214#issuecomment-2140977202
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue could be because you're on a system using FHS. `$ORIGIN` is unset so that evals to an empty string. The series of `../` makes the path go to the parent of `/` which it doesn't do and just resolves as `/`. So that results in it pulling from `/lib`.
