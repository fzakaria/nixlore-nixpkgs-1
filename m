From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Tue, 12 Nov 2024 08:07:34 +0000
Message-ID: <278529.c2469846814@nixpkgs.nixlore.dev>
In-Reply-To: <278529@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#issuecomment-2469846814
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@D3vil0p3r sorry, few last things, I've noticed that commit order is not right,     `guymager: init at 0.8.13` must be after     `libguytools: init at 2.1.0` since you can't build guymager without libguystools, but also even at 4b9b5427f5b18454bc2173f21a1aaa21a3ca10ce

```
nix-build -A guymager
error:
       … while calling the 'throw' builtin
         at /home/kirillvr/nixpkgs/lib/customisation.nix:206:13:
          205|        then makeOverridable f allArgs
          206|        else throw "lib.customisation.callPackageWith: ${error}";
             |             ^
          207|

       error: lib.customisation.callPackageWith: Function called without required argument "libbfio" at /home/kirillvr/nixpkgs/pkgs/by-name/gu/guymager/package.nix:10, did you mean "libaio", "libbfd" or "libcdio"?
```
