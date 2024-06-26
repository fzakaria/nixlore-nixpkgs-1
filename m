From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Wed, 26 Jun 2024 05:15:55 +0000
Message-ID: <322388.c2190724842@nixpkgs.nixlore.dev>
In-Reply-To: <322388@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#issuecomment-2190724842
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it just me? The final llvm for aarch64 won't pass tests (tried twice):
> 
> ```
>        > Testing Time: 1391.42s
>        >   Unsupported      :  2065
>        >   Passed           : 41654
>        >   Expectedly Failed:   151
>        >   Unresolved       :  2685
>        >   Failed           :   585
> ```

That’s strange. Both aarch64-darwin and x86_64-darwin built for me. What tests are failing? Could this be https://github.com/NixOS/nixpkgs/issues/208951 (where something needed by the tests ends up with a broken signature)?

The only difference locally is I need to cherry-pick https://github.com/NixOS/nixpkgs/pull/301366 because otherwise Meson fails to build with the store on case-sensitive APFS.
