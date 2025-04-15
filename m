From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Tue, 15 Apr 2025 15:13:39 +0000
Message-ID: <398653.c2806047508@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#issuecomment-2806047508
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer to add a setupHook in pocl to set env OCL_ICD_VENDORS. But i am not sure if it will cause some side effect.

I'm not sure how exactly setupHook is used? But setting OCL_ICD_VENDORS effectively hides all other OpenCL runtimes, so we'll want to make sure that is only done when that is explicitly wanted. It's okay for tests but we wouldn't want it to happen when installing pocl as a system-wide OpenCL provider.
