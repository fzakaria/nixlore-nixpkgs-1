From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 25 Apr 2025 09:55:38 +0000
Message-ID: <372170.c2829949659@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2829949659
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The simple solution was to add a `securityWrapperDir` option to the interface of my module and explicity pass it through, but do we have a better way of doing?

I can imagine making the whole NixOS `config` available for reading in the service module, with the caveat that it's only available on NixOS.



> Are the specifics of adding `fusermount3` to my `PATH` an artifact of using NixOS and not within the scope of the portable module?

As for adding semi-arbitrary things to the NixOS config, I'd say out of scope.
If we find a satisfactory framework for handling such things, we could add it to the scope of modular services, but let's keep it simple for now.
