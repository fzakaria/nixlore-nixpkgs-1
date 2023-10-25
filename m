From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprofiler: fix rocprof and rocprofv2
Date: Wed, 25 Oct 2023 22:24:43 +0000
Message-ID: <262798.c1780140722@nixpkgs.nixlore.dev>
In-Reply-To: <262798@nixpkgs.nixlore.dev>
References: <262798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262798#issuecomment-1780140722
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A basic test for ``rocprofiler`` is pretty easy.
See: https://github.com/NixOS/nixpkgs/issues/262615#issuecomment-1774043231
1. Compile it with ``hipcc`` (``rocmPackages.clr``)
2. Make sure it runs ``./a.out``
3. Run it with rocprofiler ``rocprof --hip-trace a.out`` & ``rocprofv2 a.out``
``rocprof`` needs a ``--`` option for any useful output. (``--stats`` ``--roctx-trace`` ``--hip-trace`` ``--hsa-trace`` ``--sys-trace``)
I suggest just using ``rocprofv2`` instead anyway.
