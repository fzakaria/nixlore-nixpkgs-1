From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.financial: 0.5.3 -> 0.5.4
Date: Sun, 30 Nov 2025 05:50:50 +0000
Message-ID: <420159.r3521101239@nixpkgs.nixlore.dev>
In-Reply-To: <420159@nixpkgs.nixlore.dev>
References: <420159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420159#pullrequestreview-3521101239
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All failing tests seem to happen from functions that financial provides, but the tests do not import. I'm thinking that I will approve this and people can report issues, since I do not use this package.

```
>>>>> processing /nix/store/r5wnkcrqx8yvmmgfsh77kby8spya0mdw-octave-10.2.0-env/share/octave/octave_packages/financial-0.5.4/blsprice.m
***** test
 [Call, Put] = blsprice (90:10:110, 100, 0.04, 1, 0.2, 0.01);
 assert (Call, [4.4037 9.3197 16.1217], 1e-4)
 assert (Put, [11.3781 6.3937 3.2952], 1e-4)
!!!!! test failed
'normcdf' undefined near line 58, column 10

The 'normcdf' function belongs to the statistics package from Octave
Forge which seems not to be installed on your system.
>>>>> processing /nix/store/r5wnkcrqx8yvmmgfsh77kby8spya0mdw-octave-10.2.0-env/share/octave/octave_packages/financial-0.5.4/blsrho.m
***** test
 [CallRho, PutRho] = blsrho (90:10:110, 100, 0.04, 1, 0.2, 0.01);
 assert (CallRho, [30.4331 49.9552 67.3271], 1e-4)
 assert (PutRho, [-65.6458 -46.1238 -28.7519], 1e-4)
!!!!! test failed
'normcdf' undefined near line 55, column 9

The 'normcdf' function belongs to the statistics package from Octave
Forge which seems not to be installed on your system.
>>>>> processing /nix/store/r5wnkcrqx8yvmmgfsh77kby8spya0mdw-octave-10.2.0-env/share/octave/octave_packages/financial-0.5.4/blstheta.m
***** test
 [CallTheta, PutTheta] = blstheta (90:10:110, 100, 0.04, 1, 0.2, 0.01);
 assert (CallTheta, [-4.2901 -5.2337 -5.1954], 1e-4)
 assert (PutTheta, [-1.3380 -2.3806 -2.4413], 1e-4)
!!!!! test failed
'normcdf' undefined near line 58, column 10

The 'normcdf' function belongs to the statistics package from Octave
Forge which seems not to be installed on your system.
```

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
