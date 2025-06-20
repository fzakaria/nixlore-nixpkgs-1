From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313: cython and pyliblo with liblo throws cython-0.29.37.1 not supported for interpreter python3.13 error
Date: Fri, 20 Jun 2025 18:44:18 +0000
Message-ID: <389149.c2992517066@nixpkgs.nixlore.dev>
In-Reply-To: <389149@nixpkgs.nixlore.dev>
References: <389149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389149#issuecomment-2992517066
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Carla only optionally depends on pyliblo, it can be removed as dependency but I am not aware of what functionality might be lost from doing it.

Raysession has a required dependency on pyliblo or a modern fork of it which does compile with modern tooling, however when I add the fork and run raysession it doesn't actually run because of `cgitb` missing which makes it sound like nobody is using raysession since nobody has reported this bug.

I would favour dropping both pyliblo and raysession and then removing carla's dependency on pyliblo. That is if nobody needs this library for other development
