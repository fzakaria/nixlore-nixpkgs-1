From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.apsimx: fixed build
Date: Sat, 02 Mar 2024 08:16:30 +0000
Message-ID: <289818.c1974702730@nixpkgs.nixlore.dev>
In-Reply-To: <289818@nixpkgs.nixlore.dev>
References: <289818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289818#issuecomment-1974702730
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Put `which` under buildInputs instead of nativeBuildInputs, it builds and doesn't error:

```
> library(apsimx)
APSIM(X) not found.
                        If APSIM(X) is installed in an alternative location,
                        set paths manually using 'apsimx_options' or 'apsim_options'.
                        You can still try as the package will look into the registry (under Windows)

```

I guess this could be shipped in this state, the users just need to provide APSIM. What do you think?
