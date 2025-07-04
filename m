From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: fix build by downgrading to python 3.12
Date: Fri, 04 Jul 2025 02:42:00 +0000
Message-ID: <422222.c3034246952@nixpkgs.nixlore.dev>
In-Reply-To: <422222@nixpkgs.nixlore.dev>
References: <422222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422222#issuecomment-3034246952
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's because paraview's submodule VTK depends on mpi4py but included as a yet another submodule and 5.13.3 has a newer VTK submodule version but does not build. 😢

ParaView has `PARAVIEW_USE_EXTERNAL_VTK` parameter, if we can utilise this, paraview can be used under 3.13, maybe?
