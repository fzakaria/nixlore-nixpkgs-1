From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.mkOptions: allow arbitrary option metadata
Date: Mon, 11 Nov 2024 15:59:23 +0000
Message-ID: <341199.c2468511044@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199#issuecomment-2468511044
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I thought maybe it makes sense to allow global variables to evalModules.


Something like this schematically: 

```
    # Public API
    evalModules = { modules = []; }:
        # calls the private API
        evalModulesPrivate = { ...  globals = ...; }:
        
        ...
        
        evalResult = evalModulesPrivate {inherit globals; };
   in evalResult;  
```
