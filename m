From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arpack: use openblas on darwin; fix build; enable eigen
Date: Sat, 28 Dec 2024 01:09:15 +0000
Message-ID: <367594.c2564125641@nixpkgs.nixlore.dev>
In-Reply-To: <367594@nixpkgs.nixlore.dev>
References: <367594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367594#issuecomment-2564125641
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure. (Is Accelerate.framework not handling single precision a known thing and definitely not something we’re holding wrong somehow?)

tho they seem to make it work: https://github.com/opencollab/arpack-ng/actions/runs/11434914625/job/31809312118

https://github.com/opencollab/arpack-ng/blob/804fa3149a0f773064198a8e883bd021832157ca/.github/workflows/jobs.yml#L184-L192

the ` FFLAGS="-ff2c -fno-second-underscore"` seem to have something to do with making it not-segfault I think with accelerate. and `EXAMPLES=on` gets more tests however still fails 2 tests.

```
         83 - issue401_tst (Failed)
         84 - issue215_tst (Failed)
```

but using openblas (and without the `FFLAGS`) it fails the same tests. [edit] these failures only happen when `EIGEN=ON`
