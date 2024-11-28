From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib/tests: better test declaration structure
Date: Thu, 28 Nov 2024 19:42:47 +0000
Message-ID: <359889.c2506692627@nixpkgs.nixlore.dev>
In-Reply-To: <359889@nixpkgs.nixlore.dev>
References: <359889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359889#issuecomment-2506692627
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to use nix-unit. For all unit tests in nixpkgs. 
This behaves far better than 'runTests' because it hooks via cpp into the nix evaluator and can also Test all kinds of Errors. 

i found it sufficient for all unit Testing scenarios in my own and other bigger Projects so far. 

Did you try it? Do you have any concerns why we should not use it?

This should solve almost all your concerns. Although I am not sure If attribute names have to start with 'test'. We could also give the parent a special name. But we must place some information into the attribute sets that allow lazy evaluation of test cases. 

Testing If the attribute set contains 'expression' could be fine probably. But this means you cannot Name you test-case itself 'expression'.
