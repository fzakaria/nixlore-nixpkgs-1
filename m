From: "mcmah309" <mcmah309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama CLI Can Access Files But API Endpoint Cannot
Date: Thu, 12 Dec 2024 17:23:44 +0000
Message-ID: <364455.c2539565074@nixpkgs.nixlore.dev>
In-Reply-To: <364455@nixpkgs.nixlore.dev>
References: <364455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364455#issuecomment-2539565074
X-GitHub-Login: mcmah309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the user route manually, by creating a system ollama user
```nix
users.ollama = {
      isSystemUser = true;
      description = "Used to give the ollama service access to henry's home directory and permissions.";
    };
```
And 
```nix
services.ollama = {
      enable = true;
      user = "ollama";
      acceleration = "cuda";
    };
```

 and could not get it to work with 
1. chmod
```
chmod +r /home/henry/test/Modelfile
``` 
2. acl rules
```
setfacl -R -m u:ollama:rx /home/henry/test
```
3. chown
```
sudo chown ollama /home/henry/test/Modelfile
```

Adding: @mweinelt
