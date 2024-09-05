From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] python312Packages.kaleido: init at 0.2.1
Date: Thu, 05 Sep 2024 16:30:56 +0000
Message-ID: <339839.c2332174744@nixpkgs.nixlore.dev>
In-Reply-To: <339839@nixpkgs.nixlore.dev>
References: <339839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339839#issuecomment-2332174744
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to resolve a merge conflict (in master, the `with maintainers; [ ]` was changed to remove the `with maintainers;`, leaving just `[ ]`), hence the `cherry-picks / check` fail:

```
Warning: Difference between 40918382dd994b2ece2ad042570031868221d155 and original 6c9867637668f00d0e7f8dac0f3312c525500c9d may warrant inspection:
1:  6c9867637668 ! 1:  40918382dd99 python312Packages.plotly: adopt
    @@ Metadata
      ## Commit message ##
         python312Packages.plotly: adopt
     
    +    (cherry picked from commit 6c9867637668f00d0e7f8dac0f3312c525500c9d)
    +
      ## pkgs/development/python-modules/plotly/default.nix ##
     @@ pkgs/development/python-modules/plotly/default.nix: buildPythonPackage rec {
          downloadPage = "https://github.com/plotly/plotly.py";
          homepage = "https://plot.ly/python/";
          license = with licenses; [ mit ];
    --    maintainers = [ ];
    +-    maintainers = with maintainers; [ ];
     +    maintainers = with maintainers; [ pandapip1 ];
        };
      }
Note this should not necessarily be treated as a hard fail, but a reviewer's attention should be drawn to it and github actions have no way of doing that but to raise a 'failure'
```
