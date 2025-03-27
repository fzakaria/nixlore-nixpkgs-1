From: "irisjae" <irisjae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Passwordless user sudo broken
Date: Thu, 27 Mar 2025 16:54:42 +0000
Message-ID: <380625.c2758764714@nixpkgs.nixlore.dev>
In-Reply-To: <380625@nixpkgs.nixlore.dev>
References: <380625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380625#issuecomment-2758764714
X-GitHub-Login: irisjae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting reveals that this was introduced on the trunk in:
```
commit 739cfd4a6f2d4ca6a86304578ef5578cae8d1924 (bisect-bad)
Merge: 6875763fab4c 11b87cbe5984
Author: Vladimír Čunát <v@cunat.cz>
Date:   Fri Apr 19 16:30:52 2024 +0200

    Merge #303527: staging-next 2024-04-12
```
To rebuild all of nixpkgs to narrow down which of the 542 commits in the merge causes this problem is beyond the power of my machine.

Worth noting is that between the working commit (6875763fab4c3da1d87599324f5412d3d34a3dac) and the failing commit (739cfd4a6f2d4ca6a86304578ef5578cae8d1924), there was this commit:
```
commit 26154be2779fbe3f8cd9b8903710ecc8a86c9dd1
Author: Sergei Trofimovich <slyich@gmail.com>
Date:   Mon Mar 25 19:27:46 2024 +0000

    linux-pam: pull upstream fix to restore empty password handling
    
    Before the change the login into users without passwords was failing:
    
        https://github.com/NixOS/nixpkgs/issues/297920
    
    It used to work when `linux-pam` used direct `shadow` access when ran as
    root. The switch to external helper have broken that use case.
    
    Let's pull accepted upstream fix to restore empty password handling.
```
