From: "adam-neeley" <adam-neeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Mathemagix compiler and interpreter throw errors
Date: Mon, 15 Jul 2024 05:46:56 +0000
Message-ID: <324970.c2227739408@nixpkgs.nixlore.dev>
In-Reply-To: <324970@nixpkgs.nixlore.dev>
References: <324970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324970#issuecomment-2227739408
X-GitHub-Login: adam-neeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I've gathered (thanks to @emilazy), implementing makeWrapper / wrapProgram is likely the best approach for this issue. I am currently working on a solution, but mention this in case others can help.

While Mathemagix recompiles (or "glues") its modules when run, this occurs in the user's home directory. There is no issue of mutable state; the only problem is access to a C++ compiler and libraries.
