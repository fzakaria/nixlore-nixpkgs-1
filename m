From: "artslob" <artslob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run container jobs using `services.github-runners`
Date: Sat, 28 Dec 2024 14:12:07 +0000
Message-ID: <306373.c2564334597@nixpkgs.nixlore.dev>
In-Reply-To: <306373@nixpkgs.nixlore.dev>
References: <306373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306373#issuecomment-2564334597
X-GitHub-Login: artslob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like its bug of `github-runner` rather then nix: 
* https://github.com/actions/checkout/issues/334
* https://github.com/actions/runner/issues/2906

Since `github-runner` provides dynamically built NodeJs as volume from host machine into docker container, it causes a lot of possible errors when host machine and docker container are not compatible. 

I tried to patch nodejs-20 to be built statically with overlay but failed.
Seems like simplest solution for me would to use action without nodejs dependency, for example `actions/checkout@v1` or https://github.com/taiki-e/checkout-action
