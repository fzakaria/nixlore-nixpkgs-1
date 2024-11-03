From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Onlyoffice document server fail to start
Date: Sun, 03 Nov 2024 19:02:37 +0000
Message-ID: <352443.c2453542339@nixpkgs.nixlore.dev>
In-Reply-To: <352443@nixpkgs.nixlore.dev>
References: <352443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352443#issuecomment-2453542339
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it can help someone, I switched to a docker installation with this : 
```nix
virtualisation.oci-containers.containers.onlyoffice =  {
      image = "onlyoffice/documentserver:latest";
      ports = ["8000:80"];
      environmentFiles = [
        config.age.secrets.onlyofficeDocumentServerKey.path
      ];
    };
```
