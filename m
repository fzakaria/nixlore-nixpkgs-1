From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openusd: propagate dependencies OpenGL
Date: Tue, 10 Jun 2025 10:29:56 +0000
Message-ID: <414827.c2958575495@nixpkgs.nixlore.dev>
In-Reply-To: <414827@nixpkgs.nixlore.dev>
References: <414827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414827#issuecomment-2958575495
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still, i am confused on which package should declare the dependency opengl. namely openusd or materialx.

If materialx should, materialx should support optional components.
e.g. when downstream package make use of materialx.

- `find_package(MaterialX OPTIONAL_COMPONENTS opengl)` will trigger `find_dependency(OpenGL REQUIRED)`
- `find_package(MaterialX)` will **not** trigger `find_dependency(OpenGL REQUIRED)`.
