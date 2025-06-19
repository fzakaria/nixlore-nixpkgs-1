From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.derivations: avoid common double-warn with warnOnInstantiate
Date: Thu, 19 Jun 2025 11:38:36 +0000
Message-ID: <414606.r2942623605@nixpkgs.nixlore.dev>
In-Reply-To: <414606@nixpkgs.nixlore.dev>
References: <414606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414606#pullrequestreview-2942623605
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approving, neat fix.

I think this needs a little more explaining why the double warning happens in the first place.
In order to understand how the fix works:

`nix-build` / `nix-instantiate` commands require both `drvPath` and `outputName`
 
drvPath ->evaluation warning: 'opensycl' has been renamed to 'adaptivecpp'
outputName -> evaluation warning: 'opensycl' has been renamed to 'adaptivecpp'

Excluding `outputName` from the warning is fine i think.

And all other attributes still contain the warning.

Skimming through the nix manual i didn't find any commands that would only interact with ignored attributes (i.e. `outputName`) Which would lead to *non-warning* behavior. So i think this good to go.

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>
