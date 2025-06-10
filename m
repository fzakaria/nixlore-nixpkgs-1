From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openusd: propagate dependencies OpenGL
Date: Tue, 10 Jun 2025 09:58:02 +0000
Message-ID: <414827.c2958462030@nixpkgs.nixlore.dev>
In-Reply-To: <414827@nixpkgs.nixlore.dev>
References: <414827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414827#issuecomment-2958462030
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO,
find_package(OpenGL) is used by the materialx project itself to link target OpenGL::OpenGL.
while find_dependency(OpenGL) is commonly used in *config.cmake module to propagate dependencies to downstream packages.

However, by looking into the generated file MaterialXConfig.cmake in nixpkgs#materialx, i did not find any word matching "find_dependency(".
